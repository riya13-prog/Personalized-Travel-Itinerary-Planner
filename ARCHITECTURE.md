# Architecture Overview

## System Architecture
- **Frontend (`travel_planner_flutter`):** Flutter 3.50+ app using declarative routing (`go_router` with path URL strategy), responsive layouts (`LayoutBuilder` sidebar/bottom navigation), and MVVM (`TravelRepository` → `ChangeNotifier` ViewModels → Views).
- **Shared Protocol (`travel_planner_client`):** Auto-generated from Serverpod `.spy.yaml` models and endpoints via `serverpod generate`.
- **Backend (`travel_planner_server`):** Serverpod 4.2 server hosting RPC endpoints, Serverpod Auth IDP (`EmailOtpIdpBaseEndpoint` + JWT), Serverpod Cloud Storage, and the compiled Flutter Web bundle (`FlutterRoute` at `/`).
- **Database (PostgreSQL via Serverpod ORM):**
  - `trip` (`Trip`) — user-owned trip configuration, dates, budget, status, and public `shareToken`.
  - `itinerary` (`Itinerary`) — versioned AI-generated `List<ItineraryDay>` schedules linked to `trip` (`onDelete=Cascade`).
  - `preference` (`Preference`) — per-user default styles, interests, pace, daily INR budget, dietary/mobility notes.
  - `saved_place` (`SavedPlace`) — bookmarked places from itineraries or destinations.
  - `trip_history` (`TripHistory`) — chronological activity log (`created`, `generated`, `regenerated_day`, `edited`, `saved_place`, `shared`, `exported`, `deleted`).
  - Serverpod Auth tables — managed by `serverpod_auth_idp_server`.

## AI & Prompt Layer
- `ItineraryPromptBuilder` (`lib/src/prompts/itinerary_prompt_builder.dart`) converts structured trip inputs and day-level refinement requests into route- and time-optimized JSON prompts.
- `AiService` (`lib/src/services/ai_service.dart`) abstracts `LlmProvider` (`GroqProvider`, `HuggingFaceProvider`, `OllamaProvider`) with automatic fallback to a deterministic route-aware planner if no external key is set.
- `ImageService` (`lib/src/services/image_service.dart`) resolves destination imagery via Unsplash API (when `unsplashAccessKey` is set) or curated Unsplash travel photography.
