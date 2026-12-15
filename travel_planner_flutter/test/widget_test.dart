// ignore_for_file: deprecated_member_use
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:serverpod_auth_idp_flutter/serverpod_auth_idp_flutter.dart';
import 'package:travel_planner/data/repositories/travel_repository.dart';
import 'package:travel_planner/ui/core/theme/app_theme.dart';
import 'package:travel_planner/ui/features/create_trip/create_trip_view.dart';
import 'package:travel_planner/ui/features/explore/explore_view.dart';
import 'package:travel_planner/ui/features/landing/landing_view.dart';
import 'package:travel_planner/ui/features/overview/overview_view.dart';
import 'package:travel_planner_client/travel_planner_client.dart';

class _FakeTravelRepository implements TravelRepository {
  final ValueNotifier<AuthSuccess?> _authNotifier = ValueNotifier(null);
  final UuidValue _uid = UuidValue.fromString(
    '550e8400-e29b-41d4-a716-446655440001',
  );

  CreateTripInput? lastCreatedInput;

  @override
  ValueListenable<AuthSuccess?> get authListenable => _authNotifier;

  @override
  bool get isAuthenticated => true;

  @override
  Client get rawClient => throw UnimplementedError();

  @override
  Future<void> signOut() async {}

  @override
  Future<DashboardSummary> getDashboardSummary() async {
    return DashboardSummary(
      totalTrips: 1,
      generatedItineraries: 1,
      savedPlacesCount: 2,
      recentTrips: [
        Trip(
          id: 1,
          userId: _uid,
          destination: 'Hyderabad',
          startDate: DateTime.utc(2026, 4, 1),
          endDate: DateTime.utc(2026, 4, 3),
          durationDays: 3,
          travelStyle: 'cultural',
          interests: ['Food', 'History'],
          groupSize: 2,
          pace: 'moderate',
          budgetPerDayInr: 2500,
          totalEstimatedCost: 4800,
          dietaryRestrictions: [],
          status: 'generated',
        ),
      ],
      recentHistory: [],
    );
  }

  @override
  Future<List<DestinationInfo>> listDestinations({
    String? vibe,
    String? query,
  }) async {
    final all = [
      DestinationInfo(
        name: 'Goa',
        country: 'India',
        vibe: 'Beach',
        tagline: 'Beaches & cafes',
        overview: 'Coastal paradise.',
        bestTime: 'Nov to Feb',
        avgBudgetPerDayInr: 3500,
        rating: 4.8,
        reviewsLabel: '18k reviews',
        priceTier: '₹₹',
        highlights: ['Palolem'],
        imageUrl: '',
      ),
      DestinationInfo(
        name: 'Manali',
        country: 'India',
        vibe: 'Mountain',
        tagline: 'Snow peaks',
        overview: 'Himalayan valley.',
        bestTime: 'Mar to Jun',
        avgBudgetPerDayInr: 3500,
        rating: 4.7,
        reviewsLabel: '12k reviews',
        priceTier: '₹₹',
        highlights: ['Rohtang Pass', 'Solang Valley'],
        imageUrl: '',
      ),
    ];
    return all.where((d) {
      if (vibe != null && vibe.isNotEmpty && d.vibe != vibe) return false;
      if (query != null &&
          query.isNotEmpty &&
          !d.name.toLowerCase().contains(query.toLowerCase())) {
        return false;
      }
      return true;
    }).toList();
  }

  @override
  Future<TripWithItinerary> createTrip(CreateTripInput input) async {
    lastCreatedInput = input;
    return TripWithItinerary(
      trip: Trip(
        id: 42,
        userId: _uid,
        destination: input.destination,
        startDate: input.startDate,
        endDate: input.endDate,
        durationDays: 3,
        travelStyle: input.travelStyle,
        interests: input.interests,
        groupSize: input.groupSize,
        pace: input.pace,
        budgetPerDayInr: input.budgetPerDayInr,
        totalEstimatedCost: 4500,
        dietaryRestrictions: input.dietaryRestrictions,
        status: 'generated',
      ),
      itinerary: null,
    );
  }

  @override
  Future<Preference> getPreferences() async {
    return Preference(
      userId: _uid,
      preferredStyles: ['cultural'],
      favoriteInterests: ['Food', 'History'],
      defaultPace: 'moderate',
      defaultBudgetPerDayInr: 3500,
      dietaryRestrictions: [],
    );
  }

  @override
  Future<Preference> savePreferences(Preference preference) async => preference;

  @override
  Future<String> createShareLink(int tripId) async => 'abc123token';

  @override
  Future<bool> revokeShareLink(int tripId) async => true;

  @override
  Future<bool> deleteTrip(int tripId) async => true;

  @override
  Future<String> exportItineraryMarkdown(int tripId) async => '# Trip';

  @override
  Future<TripWithItinerary> generateItinerary(int tripId) =>
      throw UnimplementedError();

  @override
  Future<PublicSharedTrip> getSharedTrip(String shareToken) =>
      throw UnimplementedError();

  @override
  Future<TripWithItinerary> getTripDetail(int tripId) =>
      throw UnimplementedError();

  @override
  Future<List<SavedPlace>> listSavedPlaces() async => [];

  @override
  Future<List<Trip>> listTrips() async => [];

  @override
  Future<TripWithItinerary> regenerateDay(RegenerateDayInput input) =>
      throw UnimplementedError();

  @override
  Future<bool> removeSavedPlace(int placeId) async => true;

  @override
  Future<SavedPlace> savePlace(SavedPlace place) async => place;

  @override
  Future<TripWithItinerary> updateItinerary(
    int tripId,
    List<ItineraryDay> days,
  ) => throw UnimplementedError();
}

void main() {
  testWidgets('LandingView renders hero, features, and CTA', (tester) async {
    tester.view.physicalSize = const Size(1280, 900);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);

    final repo = _FakeTravelRepository();
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light(),
        home: LandingView(repository: repo),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.textContaining('Plan your next'), findsOneWidget);
    expect(find.text('AI-Powered Planning'), findsOneWidget);
    expect(find.text('Smart Route Optimization'), findsOneWidget);
    expect(find.text('Create My Itinerary'), findsOneWidget);
  });

  testWidgets('ExploreView filters destinations by Mountain vibe', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(1280, 900);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);

    final repo = _FakeTravelRepository();
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light(),
        home: Scaffold(body: ExploreView(repository: repo)),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Goa, India'), findsOneWidget);
    expect(find.text('Manali, India'), findsOneWidget);

    await tester.tap(find.text('Mountain'));
    await tester.pumpAndSettle();

    expect(find.text('Goa, India'), findsNothing);
    expect(find.text('Manali, India'), findsOneWidget);
  });

  testWidgets('OverviewView displays KPI stats and trip cards', (tester) async {
    tester.view.physicalSize = const Size(1280, 900);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);

    final repo = _FakeTravelRepository();
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light(),
        home: Scaffold(body: OverviewView(repository: repo)),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Overview'), findsOneWidget);
    expect(find.text('Hyderabad'), findsAtLeastNWidgets(1));
    expect(find.text('Your Itineraries'), findsOneWidget);
  });

  testWidgets('CreateTripView walks through 3-step wizard', (tester) async {
    tester.view.physicalSize = const Size(1280, 900);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);

    final repo = _FakeTravelRepository();
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light(),
        home: Scaffold(body: CreateTripView(repository: repo)),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Essential Details'), findsOneWidget);
    await tester.enterText(find.byType(TextField).first, 'Jaipur');
    await tester.tap(find.text('Next Step'));
    await tester.pumpAndSettle();

    expect(find.text('Vibe & Interests'), findsOneWidget);
    await tester.tap(find.text('Next Step'));
    await tester.pumpAndSettle();

    expect(find.text('Final Logistics'), findsOneWidget);
    expect(find.text('Generate Itinerary'), findsOneWidget);
  });
}
