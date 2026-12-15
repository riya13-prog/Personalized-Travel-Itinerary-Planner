# Personalized Travel Itinerary Planner

Full-stack AI travel itinerary planner built with **Flutter**, **Serverpod 4.2**, **PostgreSQL**, and **Serverpod Cloud**.

## Key Features
- **Landing & Auth:** SaaS marketing landing page and email/passwordless authentication powered by Serverpod Auth (`serverpod_auth_idp`).
- **Workspace Overview Dashboard:** KPI summary (Total Trips, Generated Itineraries, Saved Places) and itinerary management.
- **Explore & Popular Vibes:** Curated destination catalog filterable by vibe (`Beach`, `Mountain`, `City`, `Cultural`, `Food`, `Nightlife`) with destination detail modals that launch trip planning.
- **3-Step Trip Builder:** Captures destination, dates, travel style, core interests, pacing (`relaxed`, `moderate`, `fast`), group size, daily INR budget cap, dietary restrictions, mobility notes, and additional notes.
- **AI Orchestration Engine:** Modular `LlmProvider` architecture supporting **Groq** (`llama-3.3-70b-versatile`), **Hugging Face**, **Ollama**, and a deterministic route-aware planner fallback when no API key is configured.
- **Day-Wise Itinerary View:** Time-slotted schedule (`Morning`, `Afternoon`, `Evening`, `Dining`, `Transit`) with single-day regeneration, activity editing, place bookmarking, public share links (`/shared/:token`), and Markdown export.
- **Saved Places, Activity History & Preferences:** Persistent bookmarks, full audit timeline, and user planning defaults.

## Repository Structure
- `travel_planner_server/` — Serverpod 4.2 backend, PostgreSQL models & migrations, AI/image/export services, and endpoints.
- `travel_planner_client/` — Generated type-safe Dart client library shared with Flutter.
- `travel_planner_flutter/` — Responsive Flutter Web, mobile, and desktop app (`go_router` + MVVM repositories/view-models).
- `README.md`, `ARCHITECTURE.md`, `API.md`, `SETUP.md`, `DEPLOYMENT.md` — Project documentation.
