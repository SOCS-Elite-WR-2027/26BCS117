# HomeSitter — Home Management

A house-sitting exchange app built with **Flutter** (`Source-Code/`) using `material_ui` and `shared_preferences`.

## Run Locally

```powershell
cd Source-Code
flutter pub get
flutter run -d chrome --web-port=8080
# or on Android device / emulator:
flutter run
```

## Project Layout

- `Source-Code/` — Flutter application source, tests, and platform folders
- `docs/` — Project plan (`docs/PLAN.md`) and data documentation (`docs/DATA.md`)
- `assets/` — App screenshots and static assets
- `apk/` — Built release APK location
- `setup/` — Template setup scripts and repository instructions

## Environment Variables

Copy `.env.example` to `.env` for local configuration. Never commit `.env` or any secrets.
