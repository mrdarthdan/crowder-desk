# AI team brief: Crowder Desk

Three AI tools work on this repo. Claude leads and makes every change; Gemini reviews; a local model (Qwen 3.5 9B) drafts bulk content. Helpers receive this file as context.

## What this app is
A personal dashboard: a Tauri desktop widget for Windows plus an iOS app with home and lock screen widgets. Cards show weather, Blog Plan tasks (from Benchwright), a recipe of the day (Plico), a Picket Station story, photography light, the job search, Shoot Planner and an Obsidian quick note. It is for the owner, not a public release.

## Roles
- **Claude**: builds features and fixes, runs releases, keeps the Benchwright "Release" chain current.
- **Gemini**: before each TestFlight build, reviews the codebase and checks App Store / TestFlight readiness.
- **Local model**: test data for each card, placeholder copy.

## What a Gemini release review checks
- Crash risks, failed network calls, and cards that break when one data source is down.
- Sign-in and token handling for Benchwright and Supabase; no keys or secrets in the client.
- Widget refresh behaviour and location permission use.
- Privacy labels and permission purpose text match what the app does.

## Rules
- Reviews list findings; they never edit the repo.
- Local-model output is checked by Claude before it is committed.
