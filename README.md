# HomeSitter — Home Management

A house-sitting exchange app built with **Flutter** (`Source-Code/`) using `material_ui` and `shared_preferences`.

## Features

- **Accounts & trust**: Local auth with hashed passwords, editable user profiles, non-government-ID sitter verification, and verified badges.
- **Homes & scheduling**: Private home profiles (exact address & entry instructions protected), sit scheduling with overlap detection, and calendar view.
- **Smart matching & applications**: Approximate-area search, explainable smart matching, verified-only applications, and single-sitter acceptance.
- **Digital house manual**: Private appliances, Wi-Fi, rubbish, plant/pet routines visible only to the owner and accepted sitter during the sit window.
- **Sit care**: Daily/one-time checklist builder, completion tracking, duplicate-free in-app reminders, metadata-stripped photo updates, parcel logs, and maintenance reports.
- **Messaging & AI helper**: Per-sit message thread with a grounded local assistant that answers strictly from the house manual and checklist and directs urgent issues to the owner/emergency contacts.
- **Notifications & live location sharing**: In-app notifications plus optional, consent-based, time-limited location sharing with no history stored.
- **Reviews, swaps & safety**: Post-sit reviews & trust score, opt-in no-payment home swaps between verified families, reporting/blocking, admin review list, and active-sit emergency contacts.

## Setup & Run Locally

```powershell
cd Source-Code
flutter pub get
flutter run -d chrome --web-port=8080
# or on Android device / emulator:
flutter run
flutter test
```

## Demo Accounts (Local Only)

| Role | Email | Notes |
| :--- | :--- | :--- |
| Owner / Both | `maya@example.test` | Verified demo owner with balcony herbs and 2 cats |
| Sitter | `samira@example.test` | Verified demo sitter |
| Sitter | `liam@example.test` | Pending verification demo sitter |
| Admin | `admin@example.test` | Admin reviewer for verification & safety reports |

*(All accounts and addresses in `Source-Code/lib/data/demo_data.dart` are strictly fictional.)*

## Configuration Notes

- Copy `.env.example` to `.env` for local overrides. Never commit `.env` or secrets.
- **Reminders**: Controlled via `REMINDERS_ENABLED` and `REMINDERS_LEAD_MINUTES` in `.env.example` (in-app duplicate-free scheduling).
- **AI Help Assistant**: Leave `AI_ASSISTANT_API_URL` and `AI_ASSISTANT_API_KEY` blank to use the built-in grounded local helper (`AssistantService`).

## Screenshots

- `assets/screenshots/01-app-shell.png` — Template app shell
- *(Add updated HomeSitter screenshots for Home, Sits, Calendar, House Manual, and Messages here.)*

## Known Limitations

- Persistence is local (`shared_preferences`) rather than a remote backend server.
- No live push notifications, cloud image storage, or real-time GPS backend are connected in this template build.
- Flutter SDK / Android SDK must be installed (or built via the included `.github/workflows/build-apk.yml` GitHub Actions workflow) to produce `apk/homesitter-release.apk`.

## Project Layout

- `Source-Code/` — Flutter application source, tests, and platform folders
- `docs/` — `docs/PLAN.md` and `docs/DATA.md`
- `assets/` — App screenshots and static assets
- `apk/` — Built release APK location
- `setup/` — Template setup scripts and repository instructions
