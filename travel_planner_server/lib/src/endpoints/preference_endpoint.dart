import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/core.dart';
import 'package:travel_planner_server/src/generated/protocol.dart';
import 'package:travel_planner_server/src/services/input_validator.dart';

/// Authenticated endpoint for storing and retrieving traveler planning defaults.
class PreferenceEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  /// Returns the current user's saved [Preference], or default values if unset.
  Future<Preference> getPreferences(Session session) async {
    final userId = session.authenticated!.authUserId;
    final existing = await Preference.db.findFirstRow(
      session,
      where: (t) => t.userId.equals(userId),
    );
    if (existing != null) return existing;

    return Preference(
      userId: userId,
      preferredStyles: ['cultural', 'relaxed'],
      favoriteInterests: ['Food', 'History', 'Nature'],
      defaultPace: 'moderate',
      defaultBudgetPerDayInr: 3500,
      dietaryRestrictions: [],
      updatedAt: DateTime.now().toUtc(),
    );
  }

  /// Creates or updates the current user's validated [Preference].
  Future<Preference> savePreferences(
    Session session,
    Preference input,
  ) async {
    final userId = session.authenticated!.authUserId;

    final pace = input.defaultPace.trim().toLowerCase();
    if (!InputValidator.allowedPaces.contains(pace)) {
      throw TravelPlannerException(
        message: 'Default pace must be relaxed, moderate, or fast.',
        code: 'validation_error',
      );
    }
    if (input.defaultBudgetPerDayInr < 100 ||
        input.defaultBudgetPerDayInr > 500000) {
      throw TravelPlannerException(
        message: 'Default daily budget must be between ₹100 and ₹500,000.',
        code: 'validation_error',
      );
    }

    final styles = InputValidator.cleanTagList(
      input.preferredStyles,
      field: 'Preferred styles',
      maxItems: 10,
      maxItemLen: 40,
    );
    final interests = InputValidator.cleanTagList(
      input.favoriteInterests,
      field: 'Favorite interests',
      maxItems: 15,
      maxItemLen: 50,
    );
    final dietary = InputValidator.cleanTagList(
      input.dietaryRestrictions,
      field: 'Dietary restrictions',
      maxItems: 10,
      maxItemLen: 50,
    );
    final mobility = InputValidator.cleanOptionalText(
      input.mobilityConcerns,
      field: 'Mobility concerns',
      maxLen: 300,
    );

    final existing = await Preference.db.findFirstRow(
      session,
      where: (t) => t.userId.equals(userId),
    );
    final now = DateTime.now().toUtc();

    if (existing != null) {
      return Preference.db.updateRow(
        session,
        existing.copyWith(
          preferredStyles: styles,
          favoriteInterests: interests,
          defaultPace: pace,
          defaultBudgetPerDayInr: input.defaultBudgetPerDayInr,
          dietaryRestrictions: dietary,
          mobilityConcerns: mobility,
          updatedAt: now,
        ),
      );
    }

    return Preference.db.insertRow(
      session,
      Preference(
        userId: userId,
        preferredStyles: styles,
        favoriteInterests: interests,
        defaultPace: pace,
        defaultBudgetPerDayInr: input.defaultBudgetPerDayInr,
        dietaryRestrictions: dietary,
        mobilityConcerns: mobility,
        updatedAt: now,
      ),
    );
  }
}
