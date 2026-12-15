import 'package:serverpod/serverpod.dart';
import 'package:test/test.dart';
import 'package:travel_planner_server/src/generated/protocol.dart';

import 'test_tools/serverpod_test_tools.dart';

void main() {
  withServerpod('Given TravelPlanner endpoints', (sessionBuilder, endpoints) {
    final user1 = sessionBuilder.copyWith(
      authentication: AuthenticationOverride.authenticationInfo(
        '550e8400-e29b-41d4-a716-446655440001',
        {},
      ),
    );
    final user2 = sessionBuilder.copyWith(
      authentication: AuthenticationOverride.authenticationInfo(
        '550e8400-e29b-41d4-a716-446655440002',
        {},
      ),
    );
    final unauthed = sessionBuilder.copyWith(
      authentication: AuthenticationOverride.unauthenticated(),
    );

    test('when unauthenticated then trip.listTrips throws', () async {
      await expectLater(
        endpoints.trip.listTrips(unauthed),
        throwsA(isA<ServerpodUnauthenticatedException>()),
      );
    });

    test('when fetching destinations then catalog filters by vibe', () async {
      final all = await endpoints.destination.listDestinations(unauthed);
      expect(all.length, greaterThanOrEqualTo(10));

      final beaches = await endpoints.destination.listDestinations(
        unauthed,
        vibe: 'Beach',
      );
      expect(beaches, isNotEmpty);
      expect(beaches.every((d) => d.vibe == 'Beach'), isTrue);
    });

    test(
      'when authenticated user creates, edits, regenerates, shares, and exports a trip then all data persists',
      () async {
        final created = await endpoints.trip.createTrip(
          user1,
          CreateTripInput(
            destination: 'Hyderabad',
            startDate: DateTime.utc(2026, 4, 10),
            endDate: DateTime.utc(2026, 4, 11),
            travelStyle: 'cultural',
            interests: ['Food', 'History'],
            groupSize: 2,
            pace: 'moderate',
            budgetPerDayInr: 3000,
            dietaryRestrictions: ['Vegetarian'],
            mobilityConcerns: null,
            additionalNotes: 'Focus on old city',
          ),
        );

        expect(created.trip.id, isNotNull);
        expect(created.trip.durationDays, equals(2));
        expect(created.trip.status, equals('generated'));
        expect(created.itinerary, isNotNull);
        expect(created.itinerary!.days, hasLength(2));
        expect(created.trip.totalEstimatedCost, greaterThan(0));

        final tripId = created.trip.id!;

        // Regenerate Day 1
        final afterDayRegen = await endpoints.trip.regenerateDay(
          user1,
          RegenerateDayInput(
            tripId: tripId,
            dayNumber: 1,
            vibeFeedback: 'More cafes and street food',
            newPace: 'relaxed',
          ),
        );
        expect(afterDayRegen.itinerary!.version, equals(2));
        expect(afterDayRegen.trip.pace, equals('relaxed'));

        // Update Itinerary
        final firstDay = afterDayRegen.itinerary!.days.first;
        final editedActivities = List<ItineraryActivity>.from(
          firstDay.activities,
        );
        editedActivities[0] = editedActivities[0].copyWith(
          title: 'Custom Charminar Walk',
          estimatedCostInr: 150,
          costDisplay: '₹150',
        );
        final editedDays = [
          firstDay.copyWith(activities: editedActivities),
          afterDayRegen.itinerary!.days[1],
        ];
        final afterEdit = await endpoints.trip.updateItinerary(
          user1,
          tripId,
          editedDays,
        );
        expect(
          afterEdit.itinerary!.days.first.activities.first.title,
          equals('Custom Charminar Walk'),
        );

        // Share link + sanitized public lookup + revoke
        final token = await endpoints.trip.createShareLink(user1, tripId);
        expect(token.length, greaterThanOrEqualTo(24));

        final shared = await endpoints.publicTrip.getSharedTrip(
          unauthed,
          token,
        );
        expect(shared.destination, equals('Hyderabad'));
        expect(shared.days, isNotEmpty);

        // Revoking share link blocks further public access
        final revoked = await endpoints.trip.revokeShareLink(user1, tripId);
        expect(revoked, isTrue);
        await expectLater(
          endpoints.publicTrip.getSharedTrip(unauthed, token),
          throwsA(isA<TravelPlannerException>()),
        );

        // Input validation rejects >30 day trips and insecure http:// imageUrl
        await expectLater(
          endpoints.trip.createTrip(
            user1,
            CreateTripInput(
              destination: 'Goa',
              startDate: DateTime.utc(2026, 5, 1),
              endDate: DateTime.utc(2026, 7, 1),
              travelStyle: 'beach',
              interests: ['Food'],
              groupSize: 2,
              pace: 'moderate',
              budgetPerDayInr: 3000,
              dietaryRestrictions: [],
            ),
          ),
          throwsA(isA<TravelPlannerException>()),
        );
        await expectLater(
          endpoints.savedPlace.savePlace(
            user1,
            SavedPlace(
              userId: UuidValue.fromString(
                '550e8400-e29b-41d4-a716-446655440001',
              ),
              name: 'Test',
              destination: 'Goa',
              category: 'MORNING',
              description: 'Desc',
              imageUrl: 'http://insecure.example.com/img.png',
            ),
          ),
          throwsA(isA<TravelPlannerException>()),
        );

        // Export Markdown
        final md = await endpoints.trip.exportItineraryMarkdown(user1, tripId);
        expect(md, contains('Hyderabad'));
        expect(md, contains('Custom Charminar Walk'));

        // Ownership isolation: user2 cannot view user1's trip
        await expectLater(
          endpoints.trip.getTripDetail(user2, tripId),
          throwsA(isA<TravelPlannerException>()),
        );

        // Save place + Dashboard summary + Preferences
        final savedPlace = await endpoints.savedPlace.savePlace(
          user1,
          SavedPlace(
            userId: UuidValue.fromString(
              '550e8400-e29b-41d4-a716-446655440001',
            ),
            tripId: tripId,
            name: 'Charminar',
            destination: 'Hyderabad',
            category: 'MORNING',
            description: 'Historic monument',
          ),
        );
        expect(savedPlace.id, isNotNull);

        final pref = await endpoints.preference.getPreferences(user1);
        final updatedPref = await endpoints.preference.savePreferences(
          user1,
          pref.copyWith(defaultBudgetPerDayInr: 4500),
        );
        expect(updatedPref.defaultBudgetPerDayInr, equals(4500));

        final summary = await endpoints.dashboard.getDashboardSummary(user1);
        expect(summary.totalTrips, equals(1));
        expect(summary.generatedItineraries, equals(1));
        expect(summary.savedPlacesCount, equals(1));
        expect(summary.recentHistory, isNotEmpty);
      },
    );
  });
}
