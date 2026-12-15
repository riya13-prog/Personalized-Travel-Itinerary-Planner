import 'package:flutter/foundation.dart';
import 'package:serverpod_auth_idp_flutter/serverpod_auth_idp_flutter.dart';
import 'package:travel_planner_client/travel_planner_client.dart';

/// Abstraction over backend Serverpod calls for clean testability and separation of concerns.
abstract class TravelRepository {
  ValueListenable<AuthSuccess?> get authListenable;
  bool get isAuthenticated;
  Client get rawClient;

  Future<void> signOut();
  Future<DashboardSummary> getDashboardSummary();
  Future<List<Trip>> listTrips();
  Future<TripWithItinerary> createTrip(CreateTripInput input);
  Future<TripWithItinerary> getTripDetail(int tripId);
  Future<TripWithItinerary> generateItinerary(int tripId);
  Future<TripWithItinerary> regenerateDay(RegenerateDayInput input);
  Future<TripWithItinerary> updateItinerary(
    int tripId,
    List<ItineraryDay> days,
  );
  Future<bool> deleteTrip(int tripId);
  Future<String> createShareLink(int tripId);
  Future<bool> revokeShareLink(int tripId);
  Future<String> exportItineraryMarkdown(int tripId);
  Future<PublicSharedTrip> getSharedTrip(String shareToken);
  Future<List<DestinationInfo>> listDestinations({String? vibe, String? query});
  Future<Preference> getPreferences();
  Future<Preference> savePreferences(Preference preference);
  Future<List<SavedPlace>> listSavedPlaces();
  Future<SavedPlace> savePlace(SavedPlace place);
  Future<bool> removeSavedPlace(int placeId);
}

/// Live Serverpod implementation of [TravelRepository].
class ServerpodTravelRepository implements TravelRepository {
  ServerpodTravelRepository({required this._client});

  final Client _client;

  @override
  Client get rawClient => _client;

  @override
  ValueListenable<AuthSuccess?> get authListenable =>
      _client.auth.authInfoListenable;

  @override
  bool get isAuthenticated => _client.auth.isAuthenticated;

  @override
  Future<void> signOut() => _client.auth.signOutDevice();

  @override
  Future<DashboardSummary> getDashboardSummary() =>
      _client.dashboard.getDashboardSummary();

  @override
  Future<List<Trip>> listTrips() => _client.trip.listTrips();

  @override
  Future<TripWithItinerary> createTrip(CreateTripInput input) =>
      _client.trip.createTrip(input);

  @override
  Future<TripWithItinerary> getTripDetail(int tripId) =>
      _client.trip.getTripDetail(tripId);

  @override
  Future<TripWithItinerary> generateItinerary(int tripId) =>
      _client.trip.generateItinerary(tripId);

  @override
  Future<TripWithItinerary> regenerateDay(RegenerateDayInput input) =>
      _client.trip.regenerateDay(input);

  @override
  Future<TripWithItinerary> updateItinerary(
    int tripId,
    List<ItineraryDay> days,
  ) => _client.trip.updateItinerary(tripId, days);

  @override
  Future<bool> deleteTrip(int tripId) => _client.trip.deleteTrip(tripId);

  @override
  Future<String> createShareLink(int tripId) =>
      _client.trip.createShareLink(tripId);

  @override
  Future<bool> revokeShareLink(int tripId) =>
      _client.trip.revokeShareLink(tripId);

  @override
  Future<String> exportItineraryMarkdown(int tripId) =>
      _client.trip.exportItineraryMarkdown(tripId);

  @override
  Future<PublicSharedTrip> getSharedTrip(String shareToken) =>
      _client.publicTrip.getSharedTrip(shareToken);

  @override
  Future<List<DestinationInfo>> listDestinations({
    String? vibe,
    String? query,
  }) => _client.destination.listDestinations(vibe: vibe, query: query);

  @override
  Future<Preference> getPreferences() => _client.preference.getPreferences();

  @override
  Future<Preference> savePreferences(Preference preference) =>
      _client.preference.savePreferences(preference);

  @override
  Future<List<SavedPlace>> listSavedPlaces() =>
      _client.savedPlace.listSavedPlaces();

  @override
  Future<SavedPlace> savePlace(SavedPlace place) =>
      _client.savedPlace.savePlace(place);

  @override
  Future<bool> removeSavedPlace(int placeId) =>
      _client.savedPlace.removeSavedPlace(placeId);
}
