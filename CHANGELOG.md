# Changelog

All notable changes to this project are documented in this file.

## 2026-12-29

- Raised Dart SDK constraint to ^3.14.4 and refreshed Pub dependencies (`dart pub upgrade --major-versions`); notable majors include `cupertino_icons` ^2.0.0 where applicable.
- Regenerated or synced README **Stack** tables with `pubspec.yaml` and Android/iOS toolchain (Gradle, AGP, Kotlin, **NDK**, **compileSdk / targetSdk**, JVM).
- Normalized `test/` formatting (extra blank lines removed, `dart format test/`).
- Commit: :arrow_up: Updated Flutter SDK and synced README stack tables.

## 2026-12-13

- Migrated unit tests from Mockito to Mocktail; removed generated mocks, `build_runner` from the test workflow, and `*.mocks.dart` files.
- Fixed Mocktail matchers and verification patterns where needed; validated `dart analyze` and `flutter test --coverage` across migrated suites.
- Expanded unit tests on selected apps to improve line coverage (repositories, use cases, and models).
- Commit: :test_tube: Migrated unit tests from Mockito to Mocktail and expanded coverage.

- Removed redundant imports in unit tests so `flutter analyze` passes on CI.
- Commit: :wrench: Removed redundant test imports for flutter analyze.

## 2026-12-12

- Aligned with Flutter 3.50 stable / Dart ^3.14.3 (test_version baseline); JDK 25 unchanged.
- Commit: :arrow_up: Align build toolchain and dependencies with Flutter 3.14 baseline.
  - Bumped Gradle Wrapper to 9.9.4; upgraded Pub dependencies (including material_ui ^1.13.0).
- Commit: :wrench: Updated Android build configuration.
  - Use flutter.compileSdkVersion and flutter.ndkVersion in app build.gradle.kts (AGP 9.3.1, Kotlin 2.4.20).


## 2026-11-22

- Linux CI E2E runs under xvfb-run for headless GitHub Actions runners.
- Analyze: removed unused import in settings view model test.

- Commit: Expanded app structure, tests, Linux E2E, and CI workflow.
  - Feature modules, unit tests, integration_test, and flutter_ci Linux E2E job.
- Commit: Use material_ui in integration_test to fix Flutter analyze deprecation.
  - Replaced legacy material.dart imports in integration tests for current Flutter stable analyze.

## 2026-11-21

- Commit: Added settings feature with dark theme and About/GitHub link.
  - Persisted theme via `shared_preferences`, `get_it` + `StateBuilderWidget` at app root, route `/settings` from CNAE home.
- Commit: Initial CNAE app scaffold mirrored from app-github.
  - Hierarchical navigation over IBGE CNAE v2 API, clean architecture, CI, and aligned Android toolchain.