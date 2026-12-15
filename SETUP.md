# Local Setup Guide

## Prerequisites
- Flutter SDK (`3.44+` / `3.50.3`)
- Dart SDK (`3.12+` / `3.14.3`)
- Serverpod CLI (`4.2.0`) & Serverpod Cloud CLI (`scloud`)
- Docker Desktop (for running local Postgres via `serverpod start`; not required for `dart test`, which uses embedded PostgreSQL)

## 1. Install Dependencies & Generate Code
```bash
flutter pub get
cd travel_planner_server
serverpod generate
```

## 2. Configure Optional AI & Image Secrets
Edit `travel_planner_server/config/passwords.yaml` under `shared:` (or set environment variables `GROQ_API_KEY`, `AI_PROVIDER`, `HUGGINGFACE_API_KEY`, `OLLAMA_BASE_URL`, `UNSPLASH_ACCESS_KEY`):
- `aiProvider`: `groq` (recommended), `huggingface`, or `ollama`
- `groqApiKey`: your Groq API key (`https://console.groq.com/keys`)
- `unsplashAccessKey`: optional Unsplash Access Key for dynamic destination photos

If no AI API key is configured, the backend automatically uses the built-in deterministic route-aware planner so all workflows run cleanly out of the box.

## 3. Run Locally
```bash
cd travel_planner_server
serverpod start
```

## 4. Run Tests
```bash
# Server unit + embedded PostgreSQL integration tests (no Docker needed)
cd travel_planner_server && dart test

# Flutter widget tests
cd travel_planner_flutter && flutter test
```
