# AGENTS.md

Project rules for **HomeSitter (Home Management)** built on the repository's Flutter template (`Source-Code/`).

## Rules

1. **Follow the common template and its tech stack.** Keep the existing repository layout (`Source-Code/`, `assets/`, `apk/`, `setup/`) and use Flutter/Dart with `material_ui` and `shared_preferences`. Do not restructure the template.
2. **Do only what each prompt asks.** Keep changes focused and minimal for the current step.
3. **Never commit secrets.** Do not commit `.env`, API keys, tokens, credentials, or `android/local.properties`.
4. **Run the build or tests before committing.** Run `flutter analyze` and `flutter test` inside `Source-Code/` when Flutter is available in the environment.
5. **Make one commit per prompt with the exact message provided.** Each prompt should be committed separately (at least 25 commits across the full build), paired with its `CHANGELOG.md` progression commit using the `commit-progression-changelog-builder` workflow.
6. **Do not push** unless explicitly instructed for the active workflow.
