# Serverpod Cloud Deployment Guide

`travel_planner_server` is pre-configured to build and serve the Flutter Web frontend (`serverpod run flutter_build` + `FlutterRoute` in `lib/server.dart`) alongside the Serverpod backend and managed PostgreSQL database on **Serverpod Cloud**.

## 1. First-Time Launch
From `travel_planner_server/`:
```bash
cd travel_planner_server
scloud launch
```
`scloud launch` will:
1. Create and link a new Serverpod Cloud project (writing `scloud.yaml`).
2. Provision a managed PostgreSQL database and apply migrations (`migrations/20261215093753822`).
3. Run `flutter_build` to compile `travel_planner_flutter` into `travel_planner_server/web/app`.
4. Deploy the full-stack server and Flutter Web app under HTTPS.

## 2. Configure Cloud Secrets (Groq / Unsplash)
Set your runtime API keys in Serverpod Cloud's password manager:
```bash
scloud password set aiProvider "groq"
scloud password set groqApiKey "YOUR_GROQ_API_KEY"
scloud password set unsplashAccessKey "YOUR_UNSPLASH_ACCESS_KEY"
```

## 3. Subsequent Deployments
```bash
cd travel_planner_server
scloud deploy
```

You can also enable CI/CD deployments via `.github/workflows/deploy.yml` by committing `scloud.yaml` and adding `SERVERPOD_CLOUD_TOKEN` (from `scloud auth create-token`) to your GitHub repository secrets.
