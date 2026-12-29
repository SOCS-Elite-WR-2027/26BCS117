# Changelog

---

## [7fd20c5] - 2026-12-29 22:22:00 IST

- **Progression**: `be7c3ea` --> `19d9a7b` --> `7fd20c5`
- **Old Commit Hash**: `be7c3ea`
- **New Commit Hash**: `7fd20c5`
- **Timestamp (IST)**: `2026-12-29 22:22:00 IST`
- **Commit Message**: `feat: add data models`

### Progression Summary
Added `Source-Code/lib/models/models.dart` implementing all 15 core HomeSitter entities with JSON serialization.
Included privacy-aware fields for homes, house manuals, metadata-stripped photos, and consent-based location sharing.
Added `docs/DATA.md` documenting each entity, its purpose, and privacy constraints.
Kept persistence compatible with `shared_preferences` as specified by the template.

### Keylogger Report
Checked `setup/keylogger/Windows/logs/` for the latest session log file.
No `.log` files exist in that directory, so no keylogger diff was available to compare.
All changes in this commit were generated for Phase 1, Prompt 3.
Once a keylogger session log is recorded, subsequent entries will compare against it.

---

## [be7c3ea] - 2026-12-29 22:20:00 IST

- **Progression**: `f869420` --> `12240b0` --> `be7c3ea`
- **Old Commit Hash**: `f869420`
- **New Commit Hash**: `be7c3ea`
- **Timestamp (IST)**: `2026-12-29 22:20:00 IST`
- **Commit Message**: `chore: set up project skeleton`

### Progression Summary
Added root `.gitignore` excluding secrets, `.env` files, Flutter build artifacts, IDE metadata, and runtime logs.
Added `.env.example` with local configuration placeholders for environment, optional AI assistant, and reminders.
Updated `README.md` with HomeSitter overview, local Flutter run instructions, and repository layout.
Kept the existing template structure (`Source-Code/`, `assets/`, `apk/`, `setup/`) unchanged.

### Keylogger Report
Checked `setup/keylogger/Windows/logs/` for the latest session log file.
No `.log` files exist in that directory, so no keylogger diff was available to compare.
All changes in this commit were generated for Phase 1, Prompt 2.
Once a keylogger session log is recorded, subsequent entries will compare against it.

---

## [f869420] - 2026-12-29 22:14:00 IST

- **Progression**: `3d6546c` --> `f869420`
- **Old Commit Hash**: `3d6546c`
- **New Commit Hash**: `f869420`
- **Timestamp (IST)**: `2026-12-29 22:14:00 IST`
- **Commit Message**: `docs: add project rules and plan`

### Progression Summary
Added `AGENTS.md` at the repository root defining project rules for the Flutter template and commit workflow.
Added `docs/PLAN.md` outlining the HomeSitter (Home Management) app scope, phases, and milestones.
Documented the privacy principles protecting exact home details, house manuals, and live location sharing.
Established the 28-prompt build plan covering Phase 1 through Phase 6.

### Keylogger Report
Checked `setup/keylogger/Windows/logs/` for the latest session log file.
No `.log` files exist in that directory yet, so no keylogger diff was available to compare.
All changes in this commit were generated directly from Phase 1, Prompt 1.
Once a keylogger session log is recorded, subsequent entries will compare against it.

---
