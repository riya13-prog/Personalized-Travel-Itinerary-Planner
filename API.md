# Serverpod API Reference

All endpoints are exposed via the generated `travel_planner_client` (`Client`).

## Authenticated Endpoints (`requireLogin = true`)

### `client.trip` (`TripEndpoint`)
- `createTrip(CreateTripInput input) -> Future<TripWithItinerary>`: Validates input, creates `Trip`, generates initial `Itinerary`, logs history.
- `generateItinerary(int tripId) -> Future<TripWithItinerary>`: Regenerates full itinerary (increments `version`).
- `regenerateDay(RegenerateDayInput input) -> Future<TripWithItinerary>`: Regenerates a single day with optional `vibeFeedback` and `newPace`.
- `updateItinerary(int tripId, List<ItineraryDay> days) -> Future<TripWithItinerary>`: Saves edited activities and recalculates daily & total INR costs.
- `listTrips() -> Future<List<Trip>>`: Lists user's trips newest first.
- `getTripDetail(int tripId) -> Future<TripWithItinerary>`: Fetches owned trip + latest itinerary.
- `deleteTrip(int tripId) -> Future<bool>`: Deletes owned trip and cascades itinerary.
- `createShareLink(int tripId) -> Future<String>`: Generates/enables public `shareToken`.
- `exportItineraryMarkdown(int tripId) -> Future<String>`: Returns formatted Markdown summary.

### `client.dashboard` (`DashboardEndpoint`)
- `getDashboardSummary() -> Future<DashboardSummary>`: Aggregates trip count, itinerary count, saved places count, recent trips, and recent history.

### `client.preference` (`PreferenceEndpoint`)
- `getPreferences() -> Future<Preference>`
- `savePreferences(Preference input) -> Future<Preference>`

### `client.savedPlace` (`SavedPlaceEndpoint`)
- `listSavedPlaces() -> Future<List<SavedPlace>>`
- `savePlace(SavedPlace place) -> Future<SavedPlace>`
- `removeSavedPlace(int placeId) -> Future<bool>`

## Public Endpoints
- `client.publicTrip.getSharedTrip(String shareToken) -> Future<TripWithItinerary>`
- `client.destination.listDestinations({String? vibe, String? query}) -> Future<List<DestinationInfo>>`
