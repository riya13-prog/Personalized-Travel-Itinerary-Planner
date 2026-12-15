import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;
import 'package:serverpod/serverpod.dart';
import 'package:travel_planner_server/src/generated/protocol.dart';
import 'package:travel_planner_server/src/prompts/itinerary_prompt_builder.dart';
import 'package:travel_planner_server/src/services/destination_catalog.dart';

/// Shared HTTP client reused across provider requests to avoid socket leaks.
final http.Client _sharedAiHttpClient = http.Client();

/// Abstract base class for LLM providers (mirroring the provider pattern).
abstract class LlmProvider {
  String get name;

  Future<String> generate({
    required String systemPrompt,
    required String userPrompt,
  });
}

/// Groq cloud LLM provider using OpenAI-compatible chat completions.
class GroqProvider extends LlmProvider {
  GroqProvider({
    required this.apiKey,
    this.model = 'llama-3.3-70b-versatile',
    http.Client? httpClient,
  }) : _httpClient = httpClient ?? _sharedAiHttpClient;

  final String apiKey;
  final String model;
  final http.Client _httpClient;

  @override
  String get name => 'groq';

  @override
  Future<String> generate({
    required String systemPrompt,
    required String userPrompt,
  }) async {
    final uri = Uri.parse('https://api.groq.com/openai/v1/chat/completions');
    final response = await _httpClient
        .post(
          uri,
          headers: {
            'Authorization': 'Bearer $apiKey',
            'Content-Type': 'application/json',
          },
          body: jsonEncode({
            'model': model,
            'temperature': 0.6,
            'response_format': {'type': 'json_object'},
            'messages': [
              {'role': 'system', 'content': systemPrompt},
              {'role': 'user', 'content': userPrompt},
            ],
          }),
        )
        .timeout(const Duration(seconds: 45));

    if (response.statusCode < 200 || response.statusCode >= 300) {
      throw TravelPlannerException(
        message: 'AI service returned HTTP ${response.statusCode}.',
        code: 'ai_provider_error',
      );
    }

    final decoded = jsonDecode(response.body) as Map<String, dynamic>;
    final choices = decoded['choices'] as List<dynamic>;
    final message =
        (choices.first as Map<String, dynamic>)['message']
            as Map<String, dynamic>;
    return message['content'] as String;
  }
}

/// Hugging Face Inference Router provider.
class HuggingFaceProvider extends LlmProvider {
  HuggingFaceProvider({
    required this.apiKey,
    this.model = 'meta-llama/Llama-3.1-8B-Instruct',
    http.Client? httpClient,
  }) : _httpClient = httpClient ?? _sharedAiHttpClient;

  final String apiKey;
  final String model;
  final http.Client _httpClient;

  @override
  String get name => 'huggingface';

  @override
  Future<String> generate({
    required String systemPrompt,
    required String userPrompt,
  }) async {
    final uri = Uri.parse('https://router.huggingface.co/v1/chat/completions');
    final response = await _httpClient
        .post(
          uri,
          headers: {
            'Authorization': 'Bearer $apiKey',
            'Content-Type': 'application/json',
          },
          body: jsonEncode({
            'model': model,
            'temperature': 0.6,
            'messages': [
              {'role': 'system', 'content': systemPrompt},
              {'role': 'user', 'content': userPrompt},
            ],
          }),
        )
        .timeout(const Duration(seconds: 45));

    if (response.statusCode < 200 || response.statusCode >= 300) {
      throw TravelPlannerException(
        message: 'AI service returned HTTP ${response.statusCode}.',
        code: 'ai_provider_error',
      );
    }

    final decoded = jsonDecode(response.body) as Map<String, dynamic>;
    final choices = decoded['choices'] as List<dynamic>;
    final message =
        (choices.first as Map<String, dynamic>)['message']
            as Map<String, dynamic>;
    return message['content'] as String;
  }
}

/// Local Ollama LLM provider for offline execution.
class OllamaProvider extends LlmProvider {
  OllamaProvider({
    this.baseUrl = 'http://localhost:11434',
    this.model = 'llama3',
    http.Client? httpClient,
  }) : _httpClient = httpClient ?? _sharedAiHttpClient;

  final String baseUrl;
  final String model;
  final http.Client _httpClient;

  @override
  String get name => 'ollama';

  @override
  Future<String> generate({
    required String systemPrompt,
    required String userPrompt,
  }) async {
    final cleanBase = baseUrl.endsWith('/')
        ? baseUrl.substring(0, baseUrl.length - 1)
        : baseUrl;
    final uri = Uri.parse('$cleanBase/api/chat');
    final response = await _httpClient
        .post(
          uri,
          headers: {'Content-Type': 'application/json'},
          body: jsonEncode({
            'model': model,
            'stream': false,
            'format': 'json',
            'messages': [
              {'role': 'system', 'content': systemPrompt},
              {'role': 'user', 'content': userPrompt},
            ],
          }),
        )
        .timeout(const Duration(seconds: 45));

    if (response.statusCode < 200 || response.statusCode >= 300) {
      throw TravelPlannerException(
        message: 'Local AI service returned HTTP ${response.statusCode}.',
        code: 'ai_provider_error',
      );
    }

    final decoded = jsonDecode(response.body) as Map<String, dynamic>;
    final message = decoded['message'] as Map<String, dynamic>;
    return message['content'] as String;
  }
}

/// Result returned by [AiService] after parsing and cost-normalizing an itinerary.
class GeneratedItineraryResult {
  GeneratedItineraryResult({
    required this.summary,
    required this.days,
    required this.providerUsed,
    required this.promptUsed,
  });

  final String summary;
  final List<ItineraryDay> days;
  final String providerUsed;
  final String promptUsed;
}

/// AI Orchestration Service connecting prompt templates with Groq, Hugging Face,
/// Ollama, or a deterministic route-aware planner fallback when no key is set.
class AiService {
  AiService({this.overrideProvider});

  final LlmProvider? overrideProvider;

  /// Generates a complete multi-day itinerary for [trip].
  Future<GeneratedItineraryResult> generateItinerary(
    Session session,
    Trip trip,
  ) async {
    final prompt = ItineraryPromptBuilder.buildItineraryPrompt(
      destination: trip.destination,
      startDate: trip.startDate,
      endDate: trip.endDate,
      durationDays: trip.durationDays,
      travelStyle: trip.travelStyle,
      interests: trip.interests,
      groupSize: trip.groupSize,
      pace: trip.pace,
      budgetPerDayInr: trip.budgetPerDayInr,
      dietaryRestrictions: trip.dietaryRestrictions,
      mobilityConcerns: trip.mobilityConcerns,
      additionalNotes: trip.additionalNotes,
    );

    final provider = _resolveProvider(session);
    if (provider != null) {
      try {
        final raw = await provider.generate(
          systemPrompt: ItineraryPromptBuilder.systemPrompt,
          userPrompt: prompt,
        );
        final parsed = _parseResponse(
          rawJson: raw,
          trip: trip,
          expectedDays: trip.durationDays,
        );
        return GeneratedItineraryResult(
          summary: parsed.summary,
          days: parsed.days,
          providerUsed: provider.name,
          promptUsed: prompt,
        );
      } catch (e, stack) {
        session.log(
          'AI provider ${provider.name} failed, using smart planner fallback: $e',
          level: LogLevel.warning,
          stackTrace: stack,
        );
      }
    }

    final fallback = _buildDeterministicItinerary(trip);
    return GeneratedItineraryResult(
      summary: fallback.summary,
      days: fallback.days,
      providerUsed: 'smart_planner',
      promptUsed: prompt,
    );
  }

  /// Regenerates a single [dayNumber] of an existing itinerary.
  Future<ItineraryDay> regenerateDay(
    Session session, {
    required Trip trip,
    required int dayNumber,
    required List<ItineraryDay> existingDays,
    String? vibeFeedback,
    String? newPace,
  }) async {
    final prompt = ItineraryPromptBuilder.buildDayRegenerationPrompt(
      trip: trip,
      dayNumber: dayNumber,
      existingDays: existingDays,
      vibeFeedback: vibeFeedback,
      newPace: newPace,
    );

    final provider = _resolveProvider(session);
    if (provider != null) {
      try {
        final raw = await provider.generate(
          systemPrompt: ItineraryPromptBuilder.systemPrompt,
          userPrompt: prompt,
        );
        final parsed = _parseResponse(
          rawJson: raw,
          trip: trip,
          expectedDays: 1,
          overrideDayNumber: dayNumber,
        );
        if (parsed.days.isNotEmpty) {
          return parsed.days.first;
        }
      } catch (e, stack) {
        session.log(
          'AI day regeneration failed, using smart planner fallback: $e',
          level: LogLevel.warning,
          stackTrace: stack,
        );
      }
    }

    return _buildDeterministicDay(
      trip: trip,
      dayNumber: dayNumber,
      vibeFeedback: vibeFeedback,
      variantSeed: existingDays.length + dayNumber + 1,
    );
  }

  LlmProvider? _resolveProvider(Session session) {
    if (overrideProvider != null) return overrideProvider;

    final providerName =
        (_getSecret(session, 'aiProvider', 'AI_PROVIDER') ?? 'groq')
            .trim()
            .toLowerCase();
    final groqKey = _getSecret(session, 'groqApiKey', 'GROQ_API_KEY');
    final hfKey = _getSecret(
      session,
      'huggingFaceApiKey',
      'HUGGINGFACE_API_KEY',
    );
    final ollamaUrl = _getSecret(session, 'ollamaBaseUrl', 'OLLAMA_BASE_URL');

    if (providerName == 'groq' && groqKey != null && groqKey.isNotEmpty) {
      return GroqProvider(apiKey: groqKey);
    }
    if (providerName == 'huggingface' && hfKey != null && hfKey.isNotEmpty) {
      return HuggingFaceProvider(apiKey: hfKey);
    }
    if (providerName == 'ollama' && ollamaUrl != null && ollamaUrl.isNotEmpty) {
      return OllamaProvider(baseUrl: ollamaUrl);
    }
    if (groqKey != null && groqKey.isNotEmpty) {
      return GroqProvider(apiKey: groqKey);
    }
    if (hfKey != null && hfKey.isNotEmpty) {
      return HuggingFaceProvider(apiKey: hfKey);
    }
    return null;
  }

  String? _getSecret(Session session, String passwordKey, String envKey) {
    final fromPasswords = session.passwords[passwordKey];
    if (fromPasswords != null && fromPasswords.trim().isNotEmpty) {
      return fromPasswords.trim();
    }
    final fromEnv = Platform.environment[envKey];
    if (fromEnv != null && fromEnv.trim().isNotEmpty) {
      return fromEnv.trim();
    }
    return null;
  }

  ({String summary, List<ItineraryDay> days}) _parseResponse({
    required String rawJson,
    required Trip trip,
    required int expectedDays,
    int? overrideDayNumber,
  }) {
    var cleaned = rawJson.trim();
    if (cleaned.startsWith('```')) {
      cleaned = cleaned
          .replaceFirst(RegExp(r'^```(?:json)?\s*'), '')
          .replaceFirst(RegExp(r'\s*```$'), '')
          .trim();
    }
    final startIdx = cleaned.indexOf('{');
    final endIdx = cleaned.lastIndexOf('}');
    if (startIdx >= 0 && endIdx > startIdx) {
      cleaned = cleaned.substring(startIdx, endIdx + 1);
    }

    final decoded = jsonDecode(cleaned) as Map<String, dynamic>;
    final summary = (decoded['summary'] as String?)?.trim().isNotEmpty == true
        ? (decoded['summary'] as String).trim()
        : 'Personalized ${trip.durationDays}-day ${trip.travelStyle} itinerary for ${trip.destination}.';

    final rawDays = (decoded['days'] as List<dynamic>? ?? []).take(30).toList();
    final days = <ItineraryDay>[];

    for (var i = 0; i < rawDays.length; i++) {
      final d = rawDays[i] as Map<String, dynamic>;
      final dayNum =
          overrideDayNumber ?? (d['dayNumber'] as num?)?.toInt() ?? (i + 1);
      final targetDate = trip.startDate.add(Duration(days: dayNum - 1));
      final dateLabel = (d['dateLabel'] as String?)?.trim().isNotEmpty == true
          ? (d['dateLabel'] as String).trim()
          : _fmtDate(targetDate);

      final rawActivities = (d['activities'] as List<dynamic>? ?? [])
          .take(12)
          .toList();
      final activities = rawActivities.map((item) {
        final a = item as Map<String, dynamic>;
        final rawCost = (a['estimatedCostInr'] as num?)?.toDouble() ?? 0.0;
        final cost = rawCost.clamp(0.0, 1000000.0);
        final costDisplay =
            (a['costDisplay'] as String?)?.trim().isNotEmpty == true
            ? (a['costDisplay'] as String).trim()
            : (cost == 0 ? 'Free' : '₹${cost.round()}');
        final rawMins = (a['durationMinutes'] as num?)?.toInt() ?? 90;
        return ItineraryActivity(
          slot: _normalizeSlot((a['slot'] as String?) ?? 'morning'),
          title: (a['title'] as String?)?.trim() ?? 'Local Exploration',
          description:
              (a['description'] as String?)?.trim() ??
              'Explore nearby highlights at a comfortable pace.',
          locationName:
              (a['locationName'] as String?)?.trim() ?? trip.destination,
          durationMinutes: rawMins.clamp(5, 720),
          estimatedCostInr: cost,
          costDisplay: costDisplay,
          category: (a['category'] as String?)?.trim() ?? 'sightseeing',
        );
      }).toList();

      final totalDayCost = activities.fold<double>(
        0.0,
        (sum, act) => sum + act.estimatedCostInr,
      );

      days.add(
        ItineraryDay(
          dayNumber: dayNum,
          dateLabel: dateLabel,
          title:
              (d['title'] as String?)?.trim() ??
              'Day $dayNum in ${trip.destination}',
          dailyCapInr:
              (d['dailyCapInr'] as num?)?.toDouble() ?? trip.budgetPerDayInr,
          estimatedCostInr: totalDayCost,
          activities: activities,
          notes: (d['notes'] as String?)?.trim(),
        ),
      );
    }

    if (days.isEmpty) {
      throw const FormatException('LLM returned zero itinerary days.');
    }

    return (summary: summary, days: days);
  }

  String _normalizeSlot(String slot) {
    final s = slot.trim().toLowerCase();
    const allowed = {'morning', 'afternoon', 'evening', 'dining', 'transit'};
    if (allowed.contains(s)) return s;
    if (s.contains('food') || s.contains('lunch') || s.contains('dinner')) {
      return 'dining';
    }
    if (s.contains('noon') || s.contains('after')) return 'afternoon';
    if (s.contains('night') || s.contains('even')) return 'evening';
    if (s.contains('travel') || s.contains('commute')) return 'transit';
    return 'morning';
  }

  ({String summary, List<ItineraryDay> days}) _buildDeterministicItinerary(
    Trip trip,
  ) {
    final days = List<ItineraryDay>.generate(
      trip.durationDays,
      (i) => _buildDeterministicDay(trip: trip, dayNumber: i + 1),
    );
    final summary =
        'Curated ${trip.durationDays}-day ${trip.travelStyle} itinerary for ${trip.destination} (${trip.pace} pace, ₹${trip.budgetPerDayInr.round()}/day cap for ${trip.groupSize} traveler${trip.groupSize > 1 ? 's' : ''}).';
    return (summary: summary, days: days);
  }

  ItineraryDay _buildDeterministicDay({
    required Trip trip,
    required int dayNumber,
    String? vibeFeedback,
    int variantSeed = 0,
  }) {
    final catalogMatch = DestinationCatalog.allDestinations.where(
      (d) => trip.destination.toLowerCase().contains(d.name.toLowerCase()),
    );
    final highlights = catalogMatch.isNotEmpty
        ? catalogMatch.first.highlights
        : [
            '${trip.destination} Heritage Quarter',
            '${trip.destination} Central Market & Museum',
            '${trip.destination} Scenic Promenade',
          ];

    final primarySpot =
        highlights[(dayNumber - 1 + variantSeed) % highlights.length];
    final secondarySpot =
        highlights[(dayNumber + variantSeed) % highlights.length];

    final cap = trip.budgetPerDayInr;
    final dietarySuffix = trip.dietaryRestrictions.isNotEmpty
        ? ' (${trip.dietaryRestrictions.join(', ')}-friendly options)'
        : '';
    final mobilityNote =
        (trip.mobilityConcerns != null &&
            trip.mobilityConcerns!.trim().isNotEmpty)
        ? ' Includes step-free & low-walking transit stops for ${trip.mobilityConcerns}.'
        : '';

    final themes = [
      'Heritage & Old Quarter Immersion',
      'Local Markets, Crafts & Scenic Views',
      'Hidden Gems & Culinary Trail',
      'Relaxed Cultural & Neighborhood Walk',
    ];
    final theme = (vibeFeedback != null && vibeFeedback.trim().isNotEmpty)
        ? 'Refined: ${vibeFeedback.trim()}'
        : themes[(dayNumber - 1 + variantSeed) % themes.length];

    final morningCost = (cap * 0.12).roundToDouble();
    final afternoonCost = (cap * 0.18).roundToDouble();
    final eveningCost = (cap * 0.15).roundToDouble();
    final diningCost = (cap * 0.30).roundToDouble();
    final transitCost = (cap * 0.12).roundToDouble();

    final activities = <ItineraryActivity>[
      ItineraryActivity(
        slot: 'morning',
        title: primarySpot,
        description:
            'Start early at $primarySpot to beat crowds and explore the area while temperatures are pleasant. Great match for ${trip.interests.isEmpty ? trip.travelStyle : trip.interests.first}.',
        locationName: '${trip.destination} · Core Zone',
        durationMinutes: trip.pace == 'relaxed' ? 150 : 120,
        estimatedCostInr: morningCost,
        costDisplay: '₹${morningCost.round()}',
        category: 'sightseeing',
      ),
      ItineraryActivity(
        slot: 'afternoon',
        title: secondarySpot,
        description:
            'Continue along a compact geographic loop to $secondarySpot, exploring nearby cultural landmarks and artisan streets without backtracking.',
        locationName: '${trip.destination} · Central District',
        durationMinutes: 135,
        estimatedCostInr: afternoonCost,
        costDisplay: '₹${afternoonCost.round()}',
        category: 'culture',
      ),
      if (trip.pace != 'relaxed')
        ItineraryActivity(
          slot: 'evening',
          title: '${trip.destination} Sunset Point & Promenade',
          description:
              'Wind down during golden hour at a scenic viewpoint and browse local evening stalls.',
          locationName: '${trip.destination} · Waterfront / Ridge',
          durationMinutes: 90,
          estimatedCostInr: eveningCost,
          costDisplay: '₹${eveningCost.round()}',
          category: 'relaxation',
        ),
      ItineraryActivity(
        slot: 'dining',
        title: 'Authentic ${trip.destination} Kitchen & Cafe Stop',
        description:
            'Savor regional specialties curated for your ${trip.travelStyle} vibe$dietarySuffix.',
        locationName: 'Old Town Dining Quarter',
        durationMinutes: 75,
        estimatedCostInr: diningCost,
        costDisplay: '₹${diningCost.round()}',
        category: 'food',
      ),
      ItineraryActivity(
        slot: 'transit',
        title: 'Clustered Local Metro / Cab Loop',
        description:
            'Optimized point-to-point transfers keeping all stops within a 15–20 minute radius.$mobilityNote',
        locationName: trip.destination,
        durationMinutes: 45,
        estimatedCostInr: transitCost,
        costDisplay: '₹${transitCost.round()}',
        category: 'transit',
      ),
    ];

    final totalCost = activities.fold<double>(
      0.0,
      (sum, a) => sum + a.estimatedCostInr,
    );

    return ItineraryDay(
      dayNumber: dayNumber,
      dateLabel: _fmtDate(trip.startDate.add(Duration(days: dayNumber - 1))),
      title: theme,
      dailyCapInr: cap,
      estimatedCostInr: totalCost,
      activities: activities,
      notes:
          'Activities grouped geographically for minimal transit fatigue.${mobilityNote.isNotEmpty ? mobilityNote : ''}',
    );
  }

  static String _fmtDate(DateTime dt) {
    final y = dt.year.toString().padLeft(4, '0');
    final m = dt.month.toString().padLeft(2, '0');
    final d = dt.day.toString().padLeft(2, '0');
    return '$y-$m-$d';
  }
}
