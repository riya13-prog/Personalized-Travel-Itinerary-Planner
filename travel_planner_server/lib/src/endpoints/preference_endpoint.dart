import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/core.dart';
import 'package:travel_planner_server/src/generated/protocol.dart';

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

  /// Creates or updates the current user's [Preference].
  Future<Preference> savePreferences(
    Session session,
    Preference input,
  ) async {
    final userId = session.authenticated!.authUserId;
    final existing = await Preference.db.findFirstRow(
      session,
      where: (t) => t.userId.equals(userId),
    );
    final now = DateTime.now().toUtc();

    if (existing != null) {
      return Preference.db.updateRow(
        session,
        existing.copyWith(
          preferredStyles: input.preferredStyles,
          favoriteInterests: input.favoriteInterests,
          defaultPace: input.defaultPace,
          defaultBudgetPerDayInr: input.defaultBudgetPerDayInr,
          dietaryRestrictions: input.dietaryRestrictions,
          mobilityConcerns: input.mobilityConcerns,
          updatedAt: now,
        ),
      );
    }

    return Preference.db.insertRow(
      session,
      input.copyWith(
        id: null,
        userId: userId,
        updatedAt: now,
      ),
    );
  }
}
