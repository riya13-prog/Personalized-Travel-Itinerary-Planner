import 'package:travel_planner_server/src/generated/protocol.dart';

/// Centralized input sanitization and bounds validation for server endpoints
/// and prompt builders.
class InputValidator {
  static const Set<String> allowedPaces = {'relaxed', 'moderate', 'fast'};

  static const Set<String> allowedTravelStyles = {
    'cultural',
    'relaxed',
    'adventure',
    'luxury',
    'budget',
    'beach',
    'mountain',
    'city',
    'food',
    'nightlife',
  };

  static const Set<String> allowedSlots = {
    'morning',
    'afternoon',
    'evening',
    'dining',
    'transit',
  };

  /// Strips ASCII control characters, collapses excessive whitespace, and
  /// enforces length constraints.
  static String cleanText(
    String input, {
    required String field,
    int maxLen = 200,
    bool allowEmpty = false,
  }) {
    final cleaned = input
        .replaceAll(RegExp(r'[\x00-\x1F\x7F]'), ' ')
        .replaceAll(RegExp(r'\s+'), ' ')
        .trim();

    if (!allowEmpty && cleaned.isEmpty) {
      throw TravelPlannerException(
        message: '$field cannot be empty.',
        code: 'validation_error',
      );
    }
    if (cleaned.length > maxLen) {
      throw TravelPlannerException(
        message: '$field exceeds maximum length of $maxLen characters.',
        code: 'validation_error',
      );
    }
    return cleaned;
  }

  /// Cleans optional text, returning null when blank.
  static String? cleanOptionalText(
    String? input, {
    required String field,
    int maxLen = 400,
  }) {
    if (input == null) return null;
    final cleaned = input
        .replaceAll(RegExp(r'[\x00-\x1F\x7F]'), ' ')
        .replaceAll(RegExp(r'\s+'), ' ')
        .trim();
    if (cleaned.isEmpty) return null;
    if (cleaned.length > maxLen) {
      throw TravelPlannerException(
        message: '$field exceeds maximum length of $maxLen characters.',
        code: 'validation_error',
      );
    }
    return cleaned;
  }

  /// Cleans and bounds a list of short string tags.
  static List<String> cleanTagList(
    List<String> items, {
    required String field,
    int maxItems = 15,
    int maxItemLen = 60,
  }) {
    if (items.length > maxItems) {
      throw TravelPlannerException(
        message: '$field cannot contain more than $maxItems items.',
        code: 'validation_error',
      );
    }
    final result = <String>[];
    for (final raw in items) {
      final cleaned = cleanText(
        raw,
        field: field,
        maxLen: maxItemLen,
        allowEmpty: true,
      );
      if (cleaned.isNotEmpty) {
        result.add(cleaned);
      }
    }
    return result;
  }

  /// Validates that an optional URL uses HTTPS with a non-empty host.
  static String? validateHttpsUrl(String? raw) {
    if (raw == null || raw.trim().isEmpty) return null;
    final uri = Uri.tryParse(raw.trim());
    if (uri == null || uri.scheme != 'https' || uri.host.isEmpty) {
      throw TravelPlannerException(
        message: 'Image URL must be a valid HTTPS URL.',
        code: 'validation_error',
      );
    }
    return uri.toString();
  }

  /// Sanitizes user-controlled strings before embedding into LLM prompts
  /// to defend against prompt delimiter breakouts and injection.
  static String sanitizeForPrompt(String raw, {int maxLen = 300}) {
    final cleaned = raw
        .replaceAll(RegExp(r'[\x00-\x1F\x7F<>`]+'), ' ')
        .replaceAll(RegExp(r'\s+'), ' ')
        .trim();
    if (cleaned.length <= maxLen) return cleaned;
    return cleaned.substring(0, maxLen);
  }
}
