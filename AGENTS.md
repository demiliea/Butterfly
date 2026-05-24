# Agents

## Cursor Cloud specific instructions

### Project overview

Butterfly is a cross-platform note-taking and drawing app built with Flutter/Dart. The repo has three packages:
- `api/` — pure Dart library (`butterfly_api`) with models, converters, and protocol definitions
- `app/` — main Flutter application (depends on `api/` via path)
- `docs/` — Astro/Starlight documentation site (independent, not required for app development)

No external services (databases, APIs, queues) are needed — the app is self-contained.

### Environment

- **Flutter 3.41.9** is installed at `/opt/flutter`. The `PATH` includes `/opt/flutter/bin` and the Dart SDK.
- **Rust toolchain** is pre-installed (needed for `super_native_extensions`).
- **System libraries** (`libsecret-1-dev`, `libjsoncpp-dev`, `libgtk-3-dev`, `ninja-build`) are installed for Linux desktop builds.
- **Xvfb** is available for headless testing if needed.

### Common commands

| Task | Directory | Command |
|------|-----------|---------|
| Get API deps | `api/` | `dart pub get` |
| Get app deps | `app/` | `flutter pub get` |
| Code gen (API) | `api/` | `dart run build_runner build` |
| Code gen (app) | `app/` | `dart run build_runner build` |
| Lint API | `api/` | `dart analyze` |
| Lint app | `app/` | `flutter analyze` |
| Test API | `api/` | `dart test` |
| Test app | `app/` | `flutter test` |
| Run web dev server | `app/` | `flutter run -d web-server --web-port=8080 --web-hostname=0.0.0.0` |
| Build web release | `app/` | `flutter build web` |

### Gotchas

- `build_runner` outputs are checked in; re-run code gen after modifying freezed/json-annotated models in both `api/` and `app/`.
- The `--delete-conflicting-outputs` flag is deprecated and ignored; `build_runner build` alone is sufficient.
- `flutter pub get` in `app/` emits untranslated-message warnings for i18n locales — these are informational, not errors.
- The web dev server (`flutter run -d web-server`) prints "Waiting for connection from debug service" for ~30s before serving; this is normal.
- For headless Flutter widget tests, no Xvfb is needed — `flutter test` runs without a display server.
