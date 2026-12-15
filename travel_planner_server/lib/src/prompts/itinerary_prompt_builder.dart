import 'package:travel_planner_server/src/generated/protocol.dart';

/// Prompt engineering layer that converts structured traveler preferences into
/// route- and time-optimized LLM instructions.
class ItineraryPromptBuilder {
  static const String systemPrompt = '''
You are an expert travel planner and route-optimization specialist.
Always respond with valid JSON only (no markdown fences, no commentary).
Design practical, geographically grouped day-by-day itineraries that minimize backtracking, respect daily budgets in INR, honor dietary restrictions and mobility concerns, and match the requested travel pace and style.

Return JSON matching this exact structure:
{
  "summary": "2-sentence overview of the trip plan",
  "days": [
    {
      "dayNumber": 1,
      "dateLabel": "YYYY-MM-DD",
      "title": "Short evocative theme for the day",
      "dailyCapInr": 3500,
      "notes": "Helpful logistics or local tip",
      "activities": [
        {
          "slot": "morning",
          "title": "Place or Activity Name",
          "description": "Concise practical description with specific things to do",
          "locationName": "Neighborhood or landmark",
          "durationMinutes": 120,
          "estimatedCostInr": 400,
          "costDisplay": "₹400",
          "category": "sightseeing"
        }
      ]
    }
  ]
}

Use slot values strictly from: "morning", "afternoon", "evening", "dining", "transit".
Include 4 to 5 well-sequenced slots per day depending on pace.
''';

  /// Builds the full multi-day itinerary generation prompt.
  static String buildItineraryPrompt({
    required String destination,
    required DateTime startDate,
    required DateTime endDate,
    required int durationDays,
    required String travelStyle,
    required List<String> interests,
    required int groupSize,
    required String pace,
    required double budgetPerDayInr,
    required List<String> dietaryRestrictions,
    String? mobilityConcerns,
    String? additionalNotes,
  }) {
    final startLabel = _formatDate(startDate);
    final endLabel = _formatDate(endDate);
    final interestsStr = interests.isEmpty
        ? 'local highlights, food, culture'
        : interests.join(', ');
    final dietaryInfo = dietaryRestrictions.isEmpty
        ? 'None specified'
        : dietaryRestrictions.join(', ');
    final mobilityInfo =
        (mobilityConcerns == null || mobilityConcerns.trim().isEmpty)
        ? 'None specified'
        : mobilityConcerns.trim();
    final notesInfo =
        (additionalNotes == null || additionalNotes.trim().isEmpty)
        ? 'None'
        : additionalNotes.trim();

    final paceDescription = switch (pace.toLowerCase()) {
      'relaxed' =>
        '1 to 2 main activities per day with plenty of rest and downtime',
      'fast' =>
        '3 to 4 main activities per day, exploring briskly from morning to night',
      _ => '2 to 3 main activities per day with balanced downtime',
    };

    return '''
Create a detailed $durationDays-day itinerary for $destination from $startLabel to $endLabel.

Traveler Profile:
- Travel Style / Vibe: $travelStyle
- Group Size: $groupSize traveler(s)
- Core Interests: $interestsStr
- Pacing: $pace ($paceDescription)
- Daily Budget Cap: ₹${budgetPerDayInr.round()} INR per day
- Dietary Restrictions: $dietaryInfo
- Mobility Considerations: $mobilityInfo
- Additional Notes: $notesInfo

Route & Time Optimization Requirements:
- Cluster nearby neighborhoods together on the same day to minimize travel time and backtracking.
- Include realistic durations (in minutes) and estimated INR costs per activity.
- Keep each day's total estimated cost near or under ₹${budgetPerDayInr.round()}.
- Include local dining recommendations that respect dietary needs and realistic transit tips.
''';
  }

  /// Builds a prompt to regenerate a single day while preserving trip continuity.
  static String buildDayRegenerationPrompt({
    required Trip trip,
    required int dayNumber,
    required List<ItineraryDay> existingDays,
    String? vibeFeedback,
    String? newPace,
  }) {
    final targetDate = trip.startDate.add(Duration(days: dayNumber - 1));
    final otherHighlights = existingDays
        .where((d) => d.dayNumber != dayNumber)
        .map(
          (d) =>
              'Day ${d.dayNumber} (${d.title}): ${d.activities.map((a) => a.title).join(', ')}',
        )
        .join('\n');

    final pace = (newPace != null && newPace.isNotEmpty) ? newPace : trip.pace;
    final feedback = (vibeFeedback == null || vibeFeedback.trim().isEmpty)
        ? 'Refresh with fresh, non-overlapping recommendations in the same destination.'
        : vibeFeedback.trim();

    return '''
Regenerate ONLY Day $dayNumber (${_formatDate(targetDate)}) for a trip to ${trip.destination}.
Return JSON with "summary" and a single-element "days" array for dayNumber $dayNumber.

Trip Constraints:
- Travel Style: ${trip.travelStyle}
- Pace: $pace
- Group Size: ${trip.groupSize}
- Daily Budget Cap: ₹${trip.budgetPerDayInr.round()} INR
- Interests: ${trip.interests.join(', ')}
- Dietary Restrictions: ${trip.dietaryRestrictions.isEmpty ? 'None' : trip.dietaryRestrictions.join(', ')}
- Mobility Concerns: ${trip.mobilityConcerns ?? 'None'}
- User Refinement Request: $feedback

Avoid repeating places already scheduled on other days:
$otherHighlights
''';
  }

  static String _formatDate(DateTime dt) {
    final y = dt.year.toString().padLeft(4, '0');
    final m = dt.month.toString().padLeft(2, '0');
    final d = dt.day.toString().padLeft(2, '0');
    return '$y-$m-$d';
  }
}
