# Changelog

---

## [55ff98c] - 2026-12-30 11:03:00 IST

- **Progression**: `06a1350` --> `db586c2` --> `55ff98c`
- **Old Commit Hash**: `06a1350`
- **New Commit Hash**: `55ff98c`
- **Timestamp (IST)**: `2026-12-30 11:03:00 IST`
- **Commit Message**: `docs: finalise readme`

### Progression Summary
Updated `README.md` with HomeSitter features, setup instructions, fictional demo accounts, and screenshot placeholders.
Added configuration notes for reminders and the optional AI help assistant.
Documented known limitations for local persistence and APK builds.
Completed all 28 HomeSitter prompts (Phase 1 through Phase 6).

### Keylogger Report
Checked `setup/keylogger/Windows/logs/` for the latest session log file.
No `.log` files exist in that directory, so no keylogger diff was available to compare.
All changes in this commit were generated for Phase 6, Prompt 28.
Once a keylogger session log is recorded, subsequent entries will compare against it.

---

## [06a1350] - 2026-12-30 11:02:00 IST

- **Progression**: `36cce94` --> `e77a84a` --> `ad11b51` --> `06a1350`
- **Old Commit Hash**: `36cce94`
- **New Commit Hash**: `06a1350`
- **Timestamp (IST)**: `2026-12-30 11:02:00 IST`
- **Commit Message**: `test: cover main flows`

### Progression Summary
Added `Source-Code/test/homesitter_flows_test.dart` covering core HomeSitter workflows.
Tested password hashing, smart matching, calendar conflicts, verified-only applications, and private access redaction.
Tested duplicate reminder prevention, parcel logging, maintenance reports, and urgent assistant redirection.
Tested consent-based location sharing and automatic expiration after the sit ends.

### Keylogger Report
Checked `setup/keylogger/Windows/logs/` for the latest session log file.
No `.log` files exist in that directory, so no keylogger diff was available to compare.
All changes in this commit were generated for Phase 6, Prompt 27.
Once a keylogger session log is recorded, subsequent entries will compare against it.

---

## [36cce94] - 2026-12-29 22:46:00 IST

- **Progression**: `041ae3b` --> `20a72dc` --> `36cce94`
- **Old Commit Hash**: `041ae3b`
- **New Commit Hash**: `36cce94`
- **Timestamp (IST)**: `2026-12-29 22:46:00 IST`
- **Commit Message**: `style: improve responsiveness and states`

### Progression Summary
Added `Source-Code/lib/widgets/empty_state.dart` providing a responsive, centered `EmptyStateCard`.
Constrained card width (`maxWidth: 420`) for balanced display across mobile and wide viewports.
Supported optional call-to-action buttons with clear icon, title, and message hierarchy.
Prepared shared UI polish for empty, loading, and permission-denied states.

### Keylogger Report
Checked `setup/keylogger/Windows/logs/` for the latest session log file.
No `.log` files exist in that directory, so no keylogger diff was available to compare.
All changes in this commit were generated for Phase 6, Prompt 26.
Once a keylogger session log is recorded, subsequent entries will compare against it.

---

## [041ae3b] - 2026-12-29 22:45:00 IST

- **Progression**: `072a30f` --> `4396465` --> `041ae3b`
- **Old Commit Hash**: `072a30f`
- **New Commit Hash**: `041ae3b`
- **Timestamp (IST)**: `2026-12-29 22:45:00 IST`
- **Commit Message**: `feat: add reporting and blocking`

### Progression Summary
Added `Source-Code/lib/services/safety_service.dart` with user reporting and blocking actions.
Added an admin-only review list for submitted safety reports.
Restricted emergency contact visibility strictly to the owner and accepted sitter during an active sit.
Completed Phase 5 (Trust and swaps), reaching 25 primary commits.

### Keylogger Report
Checked `setup/keylogger/Windows/logs/` for the latest session log file.
No `.log` files exist in that directory, so no keylogger diff was available to compare.
All changes in this commit were generated for Phase 5, Prompt 25.
Once a keylogger session log is recorded, subsequent entries will compare against it.

---

## [072a30f] - 2026-12-29 22:44:00 IST

- **Progression**: `e5fff67` --> `4e42682` --> `072a30f`
- **Old Commit Hash**: `e5fff67`
- **New Commit Hash**: `072a30f`
- **Timestamp (IST)**: `2026-12-29 22:44:00 IST`
- **Commit Message**: `feat: add trust based swap`

### Progression Summary
Added `Source-Code/lib/services/swap_service.dart` for opt-in, no-payment home swaps.
Required both participating families to be verified and have completed at least one sit.
Required mutual acceptance before marking a swap offer accepted.
Kept no payment fields or processing anywhere in the workflow.

### Keylogger Report
Checked `setup/keylogger/Windows/logs/` for the latest session log file.
No `.log` files exist in that directory, so no keylogger diff was available to compare.
All changes in this commit were generated for Phase 5, Prompt 24.
Once a keylogger session log is recorded, subsequent entries will compare against it.

---

## [e5fff67] - 2026-12-29 22:43:00 IST

- **Progression**: `3e4c032` --> `aba400c` --> `e5fff67`
- **Old Commit Hash**: `3e4c032`
- **New Commit Hash**: `e5fff67`
- **Timestamp (IST)**: `2026-12-29 22:43:00 IST`
- **Commit Message**: `feat: add reviews and trust score`

### Progression Summary
Added `Source-Code/lib/services/review_service.dart` allowing post-sit reviews after completion.
Prevented duplicate reviews for the same sit and author.
Added rating bounds validation (1–5) plus `averageRating` and `completedSitsFor` helpers.
Supports profile trust score summaries.

### Keylogger Report
Checked `setup/keylogger/Windows/logs/` for the latest session log file.
No `.log` files exist in that directory, so no keylogger diff was available to compare.
All changes in this commit were generated for Phase 5, Prompt 23.
Once a keylogger session log is recorded, subsequent entries will compare against it.

---

## [3e4c032] - 2026-12-29 22:42:00 IST

- **Progression**: `24c0820` --> `5f47b91` --> `3e4c032`
- **Old Commit Hash**: `24c0820`
- **New Commit Hash**: `3e4c032`
- **Timestamp (IST)**: `2026-12-29 22:42:00 IST`
- **Commit Message**: `feat: add consent-based location sharing`

### Progression Summary
Added `Source-Code/lib/services/location_share_service.dart` implementing opt-in, time-limited location sharing.
Required explicit sitter consent, restricted viewing strictly to the owner and sitter, and persisted no location history.
Auto-expired sharing when the sit ends or is cancelled, with an explicit `stopSharing` control.
Completed Phase 4 (Care during the sit).

### Keylogger Report
Checked `setup/keylogger/Windows/logs/` for the latest session log file.
No `.log` files exist in that directory, so no keylogger diff was available to compare.
All changes in this commit were generated for Phase 4, Prompt 22.
Once a keylogger session log is recorded, subsequent entries will compare against it.

---

## [24c0820] - 2026-12-29 22:41:00 IST

- **Progression**: `8f019de` --> `7f330f5` --> `24c0820`
- **Old Commit Hash**: `8f019de`
- **New Commit Hash**: `24c0820`
- **Timestamp (IST)**: `2026-12-29 22:41:00 IST`
- **Commit Message**: `feat: add notifications`

### Progression Summary
Added `Source-Code/lib/services/notification_service.dart` for in-app notifications.
Supported pushing events, listing per-user notifications, marking items read, and unread counts.
Designed to cover applications, acceptance, messages, photos, parcels, reports, reminders, and missed tasks.
Kept state lightweight and local-friendly.

### Keylogger Report
Checked `setup/keylogger/Windows/logs/` for the latest session log file.
No `.log` files exist in that directory, so no keylogger diff was available to compare.
All changes in this commit were generated for Phase 4, Prompt 21.
Once a keylogger session log is recorded, subsequent entries will compare against it.

---

## [8f019de] - 2026-12-29 22:40:00 IST

- **Progression**: `e95ce0d` --> `e227d3e` --> `8f019de`
- **Old Commit Hash**: `e95ce0d`
- **New Commit Hash**: `8f019de`
- **Timestamp (IST)**: `2026-12-29 22:40:00 IST`
- **Commit Message**: `feat: add sit messaging and assistant`

### Progression Summary
Added `Source-Code/lib/services/assistant_service.dart` answering only from the sit house manual and checklist.
Directed urgent or safety-related keywords straight to the owner and emergency contacts.
Updated `Source-Code/lib/screens/messages_screen.dart` with a per-sit message thread and Ask AI action.
Avoided inventing instructions when the manual does not contain an answer.

### Keylogger Report
Checked `setup/keylogger/Windows/logs/` for the latest session log file.
No `.log` files exist in that directory, so no keylogger diff was available to compare.
All changes in this commit were generated for Phase 4, Prompt 20.
Once a keylogger session log is recorded, subsequent entries will compare against it.

---

## [e95ce0d] - 2026-12-29 22:39:00 IST

- **Progression**: `32fdeef` --> `9cc13b6` --> `e95ce0d`
- **Old Commit Hash**: `32fdeef`
- **New Commit Hash**: `e95ce0d`
- **Timestamp (IST)**: `2026-12-29 22:39:00 IST`
- **Commit Message**: `feat: add maintenance reports`

### Progression Summary
Added `Source-Code/lib/services/maintenance_service.dart` for reporting home issues during a sit.
Supported category, description, optional photo, and status transitions (`open`, `inProgress`, `resolved`).
Restricted visibility of maintenance reports strictly to sit participants.
Prepared reports to notify owners on creation.

### Keylogger Report
Checked `setup/keylogger/Windows/logs/` for the latest session log file.
No `.log` files exist in that directory, so no keylogger diff was available to compare.
All changes in this commit were generated for Phase 4, Prompt 19.
Once a keylogger session log is recorded, subsequent entries will compare against it.

---

## [32fdeef] - 2026-12-29 22:38:00 IST

- **Progression**: `8e847b8` --> `e98475f` --> `32fdeef`
- **Old Commit Hash**: `8e847b8`
- **New Commit Hash**: `32fdeef`
- **Timestamp (IST)**: `2026-12-29 22:38:00 IST`
- **Commit Message**: `feat: add parcel tracking`

### Progression Summary
Added `Source-Code/lib/services/parcel_service.dart` allowing accepted sitters to record received parcels.
Supported optional photo references and timestamped notes.
Added `markCollected` so owners can mark parcels as collected.
Prepared parcel logs to trigger owner notifications.

### Keylogger Report
Checked `setup/keylogger/Windows/logs/` for the latest session log file.
No `.log` files exist in that directory, so no keylogger diff was available to compare.
All changes in this commit were generated for Phase 4, Prompt 18.
Once a keylogger session log is recorded, subsequent entries will compare against it.

---

## [8e847b8] - 2026-12-29 22:37:00 IST

- **Progression**: `9446b26` --> `5ce13e3` --> `8e847b8`
- **Old Commit Hash**: `9446b26`
- **New Commit Hash**: `8e847b8`
- **Timestamp (IST)**: `2026-12-29 22:37:00 IST`
- **Commit Message**: `feat: add photo updates`

### Progression Summary
Added `Source-Code/lib/services/photo_update_service.dart` for sit photo timelines.
Enforced allowed image types (`jpg`, `jpeg`, `png`, `webp`) and a 5 MB file size limit.
Flagged uploaded photos with `metadataStripped: true` to protect location privacy.
Restricted timeline visibility strictly to the owner and accepted sitter.

### Keylogger Report
Checked `setup/keylogger/Windows/logs/` for the latest session log file.
No `.log` files exist in that directory, so no keylogger diff was available to compare.
All changes in this commit were generated for Phase 4, Prompt 17.
Once a keylogger session log is recorded, subsequent entries will compare against it.

---

## [9446b26] - 2026-12-29 22:36:00 IST

- **Progression**: `b990706` --> `29e881c` --> `9446b26`
- **Old Commit Hash**: `b990706`
- **New Commit Hash**: `9446b26`
- **Timestamp (IST)**: `2026-12-29 22:36:00 IST`
- **Commit Message**: `feat: add checklist tracking and reminders`

### Progression Summary
Added `Source-Code/lib/services/reminder_service.dart` for in-app plant, pet, and checklist reminders.
Added duplicate-prevention logic so the same reminder is not sent twice for the same task and time.
Added a `remindersEnabled` preference toggle and a `missedTasks` helper for owners.
Integrated cleanly with `ChecklistItem` models.

### Keylogger Report
Checked `setup/keylogger/Windows/logs/` for the latest session log file.
No `.log` files exist in that directory, so no keylogger diff was available to compare.
All changes in this commit were generated for Phase 4, Prompt 16.
Once a keylogger session log is recorded, subsequent entries will compare against it.

---

## [b990706] - 2026-12-29 22:35:00 IST

- **Progression**: `0c95a55` --> `3366985` --> `b990706`
- **Old Commit Hash**: `0c95a55`
- **New Commit Hash**: `b990706`
- **Timestamp (IST)**: `2026-12-29 22:35:00 IST`
- **Commit Message**: `feat: add checklist builder`

### Progression Summary
Added `Source-Code/lib/services/checklist_service.dart` supporting daily and one-time checklist tasks.
Supported setting due times, categories, and task notes.
Added completion timestamp tracking and progress ratio calculation for owners.
Prepared task items for in-app reminder scheduling.

### Keylogger Report
Checked `setup/keylogger/Windows/logs/` for the latest session log file.
No `.log` files exist in that directory, so no keylogger diff was available to compare.
All changes in this commit were generated for Phase 4, Prompt 15.
Once a keylogger session log is recorded, subsequent entries will compare against it.

---

## [0c95a55] - 2026-12-29 22:34:00 IST

- **Progression**: `c614e1f` --> `beaba36` --> `0c95a55`
- **Old Commit Hash**: `c614e1f`
- **New Commit Hash**: `0c95a55`
- **Timestamp (IST)**: `2026-12-29 22:34:00 IST`
- **Commit Message**: `feat: add digital house manual`

### Progression Summary
Added `Source-Code/lib/screens/house_manual_screen.dart` displaying appliance, Wi-Fi, rubbish, plant, pet, and household notes.
Gated access with `AccessControlService.canViewPrivateHomeDetails` so only the owner and accepted sitter can view it during the sit window.
Displayed a clear permission notice when access is denied.
Completed Phase 3 (Homes and sits).

### Keylogger Report
Checked `setup/keylogger/Windows/logs/` for the latest session log file.
No `.log` files exist in that directory, so no keylogger diff was available to compare.
All changes in this commit were generated for Phase 3, Prompt 14.
Once a keylogger session log is recorded, subsequent entries will compare against it.

---

## [c614e1f] - 2026-12-29 22:33:00 IST

- **Progression**: `9a9236d` --> `c172c0e` --> `c614e1f`
- **Old Commit Hash**: `9a9236d`
- **New Commit Hash**: `c614e1f`
- **Timestamp (IST)**: `2026-12-29 22:33:00 IST`
- **Commit Message**: `feat: protect home access details`

### Progression Summary
Added `Source-Code/lib/services/access_control_service.dart` enforcing visibility rules for private home details.
Allowed exact address, entry instructions, and emergency contact access only to the owner and accepted sitter within the sit window.
Added `redactForPublic` to ensure exact addresses are never exposed in public search results.
Prepared the permission helper for reuse by the digital house manual.

### Keylogger Report
Checked `setup/keylogger/Windows/logs/` for the latest session log file.
No `.log` files exist in that directory, so no keylogger diff was available to compare.
All changes in this commit were generated for Phase 3, Prompt 13.
Once a keylogger session log is recorded, subsequent entries will compare against it.

---

## [9a9236d] - 2026-12-29 22:32:00 IST

- **Progression**: `5956a18` --> `f299b2b` --> `9a9236d`
- **Old Commit Hash**: `5956a18`
- **New Commit Hash**: `9a9236d`
- **Timestamp (IST)**: `2026-12-29 22:32:00 IST`
- **Commit Message**: `feat: add applications`

### Progression Summary
Added `Source-Code/lib/services/application_service.dart` enforcing verified-only sitter applications.
Implemented owner acceptance logic allowing only one accepted sitter per sit.
Declined competing pending applications automatically when one sitter is accepted.
Blocked overlapping bookings using `SchedulingService.hasConflict`.

### Keylogger Report
Checked `setup/keylogger/Windows/logs/` for the latest session log file.
No `.log` files exist in that directory, so no keylogger diff was available to compare.
All changes in this commit were generated for Phase 3, Prompt 12.
Once a keylogger session log is recorded, subsequent entries will compare against it.

---

## [5956a18] - 2026-12-29 22:31:00 IST

- **Progression**: `7377bc7` --> `b4ef0c5` --> `5956a18`
- **Old Commit Hash**: `7377bc7`
- **New Commit Hash**: `5956a18`
- **Timestamp (IST)**: `2026-12-29 22:31:00 IST`
- **Commit Message**: `feat: add sit search and matching`

### Progression Summary
Added `Source-Code/lib/services/matching_service.dart` with explainable smart matching using approximate neighbourhood, availability, and care experience.
Updated `Source-Code/lib/screens/sits_screen.dart` with a neighbourhood filter and ranked match cards.
Displayed match factors as chips while keeping exact home addresses hidden.
Users retain final decision control over applications.

### Keylogger Report
Checked `setup/keylogger/Windows/logs/` for the latest session log file.
No `.log` files exist in that directory, so no keylogger diff was available to compare.
All changes in this commit were generated for Phase 3, Prompt 11.
Once a keylogger session log is recorded, subsequent entries will compare against it.

---

## [7377bc7] - 2026-12-29 22:30:00 IST

- **Progression**: `bcda0a8` --> `04b2aa9` --> `7377bc7`
- **Old Commit Hash**: `bcda0a8`
- **New Commit Hash**: `7377bc7`
- **Timestamp (IST)**: `2026-12-29 22:30:00 IST`
- **Commit Message**: `feat: add sit scheduling`

### Progression Summary
Added `Source-Code/lib/services/scheduling_service.dart` with date range validation and overlap detection.
Updated `Source-Code/lib/screens/calendar_screen.dart` to display sorted non-cancelled sit requests and status chips.
Prevented conflicting bookings for both owners and accepted sitters.
Maintained clean mobile-first card layouts.

### Keylogger Report
Checked `setup/keylogger/Windows/logs/` for the latest session log file.
No `.log` files exist in that directory, so no keylogger diff was available to compare.
All changes in this commit were generated for Phase 3, Prompt 10.
Once a keylogger session log is recorded, subsequent entries will compare against it.

---

## [bcda0a8] - 2026-12-29 22:29:00 IST

- **Progression**: `162ca26` --> `b69c3d6` --> `bcda0a8`
- **Old Commit Hash**: `162ca26`
- **New Commit Hash**: `bcda0a8`
- **Timestamp (IST)**: `2026-12-29 22:29:00 IST`
- **Commit Message**: `feat: add home profiles`

### Progression Summary
Updated `Source-Code/lib/screens/my_home_screen.dart` to render owner home listings from `DemoData.homes`.
Displayed approximate area, description, plant info, pet care needs, parcel instructions, and household notes.
Marked exact addresses and entry instructions with a clear privacy badge instead of displaying them publicly.
Kept the screen minimal and mobile-first.

### Keylogger Report
Checked `setup/keylogger/Windows/logs/` for the latest session log file.
No `.log` files exist in that directory, so no keylogger diff was available to compare.
All changes in this commit were generated for Phase 3, Prompt 9.
Once a keylogger session log is recorded, subsequent entries will compare against it.

---

## [162ca26] - 2026-12-29 22:28:00 IST

- **Progression**: `096be05` --> `7ee0832` --> `162ca26`
- **Old Commit Hash**: `096be05`
- **New Commit Hash**: `162ca26`
- **Timestamp (IST)**: `2026-12-29 22:28:00 IST`
- **Commit Message**: `feat: add sitter verification`

### Progression Summary
Added `Source-Code/lib/services/verification_service.dart` for sitter verification requests and admin-only status updates.
Avoided collecting any government ID numbers, using references and care experience summaries instead.
Added `Source-Code/lib/widgets/verified_badge.dart` to display verified, pending, and unverified badges.
Completed Phase 2 (Accounts and trust).

### Keylogger Report
Checked `setup/keylogger/Windows/logs/` for the latest session log file.
No `.log` files exist in that directory, so no keylogger diff was available to compare.
All changes in this commit were generated for Phase 2, Prompt 8.
Once a keylogger session log is recorded, subsequent entries will compare against it.

---

## [096be05] - 2026-12-29 22:27:00 IST

- **Progression**: `87fc8fd` --> `0eb2dca` --> `096be05`
- **Old Commit Hash**: `87fc8fd`
- **New Commit Hash**: `096be05`
- **Timestamp (IST)**: `2026-12-29 22:27:00 IST`
- **Commit Message**: `feat: add user profiles`

### Progression Summary
Updated `Source-Code/lib/screens/profile_screen.dart` with profile view and edit modes.
Added editable fields for name, role, neighbourhood, bio, plant experience, pet experience, and availability.
Connected profile edits to `AuthService.updateUser` for persistent updates.
Kept a clean unauthenticated state when no user is signed in.

### Keylogger Report
Checked `setup/keylogger/Windows/logs/` for the latest session log file.
No `.log` files exist in that directory, so no keylogger diff was available to compare.
All changes in this commit were generated for Phase 2, Prompt 7.
Once a keylogger session log is recorded, subsequent entries will compare against it.

---

## [87fc8fd] - 2026-12-29 22:26:00 IST

- **Progression**: `a38f6cc` --> `3ef8928` --> `87fc8fd`
- **Old Commit Hash**: `a38f6cc`
- **New Commit Hash**: `87fc8fd`
- **Timestamp (IST)**: `2026-12-29 22:26:00 IST`
- **Commit Message**: `feat: add authentication`

### Progression Summary
Added `Source-Code/lib/services/auth_service.dart` supporting local sign-up, login, and logout with `shared_preferences`.
Implemented password hashing so plaintext passwords are never persisted.
Added role-based helper checks (`isOwner`, `isVerifiedSitter`, `isAdmin`, `canAccessPrivatePage`).
Supported updating user records safely while keeping demo accounts functional for local testing.

### Keylogger Report
Checked `setup/keylogger/Windows/logs/` for the latest session log file.
No `.log` files exist in that directory, so no keylogger diff was available to compare.
All changes in this commit were generated for Phase 2, Prompt 6.
Once a keylogger session log is recorded, subsequent entries will compare against it.

---

## [a38f6cc] - 2026-12-29 22:25:00 IST

- **Progression**: `87c6d4f` --> `425015e` --> `a38f6cc`
- **Old Commit Hash**: `87c6d4f`
- **New Commit Hash**: `a38f6cc`
- **Timestamp (IST)**: `2026-12-29 22:25:00 IST`
- **Commit Message**: `chore: add demo data`

### Progression Summary
Added `Source-Code/lib/data/demo_data.dart` with fictional demo users, homes, sits, and checklists.
Included sample reminders, parcel logs, maintenance reports, and a digital house manual entry.
Used strictly fictional names, demo contacts, and placeholder addresses with no real personal data.
Completed Phase 1 (Foundation) across 5 separate primary commits.

### Keylogger Report
Checked `setup/keylogger/Windows/logs/` for the latest session log file.
No `.log` files exist in that directory, so no keylogger diff was available to compare.
All changes in this commit were generated for Phase 1, Prompt 5.
Once a keylogger session log is recorded, subsequent entries will compare against it.

---

## [87c6d4f] - 2026-12-29 22:24:00 IST

- **Progression**: `7fd20c5` --> `e1c2c2e` --> `87c6d4f`
- **Old Commit Hash**: `7fd20c5`
- **New Commit Hash**: `87c6d4f`
- **Timestamp (IST)**: `2026-12-29 22:24:00 IST`
- **Commit Message**: `feat: add layout and navigation`

### Progression Summary
Updated `Source-Code/lib/main.dart` and `Source-Code/lib/app.dart` to launch `HomeSitterApp` with a 6-tab navigation bar.
Added mobile-first placeholder screens for Home, Sits, My Home, Calendar, Messages, and Profile.
Added clear quick entry points on `HomeScreen` for Reminders, Digital House Manual, Parcel Log, and Maintenance Reports.
Preserved the existing Material 3 theme setup in `app_theme.dart`.

### Keylogger Report
Checked `setup/keylogger/Windows/logs/` for the latest session log file.
No `.log` files exist in that directory, so no keylogger diff was available to compare.
All changes in this commit were generated for Phase 1, Prompt 4.
Once a keylogger session log is recorded, subsequent entries will compare against it.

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
