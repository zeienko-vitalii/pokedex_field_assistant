# Pokedex Field Assistant

<!-- ![coverage][coverage_badge] -->

[![style: very good analysis][very_good_analysis_badge]][very_good_analysis_link]
[![License: MIT][license_badge]][license_link]

Pokedex Field Assistant is a Flutter coding-task prototype for Kanto field
researchers. The app lets researchers search Pokemon with PokéAPI, inspect
Pokemon details, save bookmarks, and request simple weather-based
recommendations.

## How this project was created

This app was generated with
[Very Good CLI](https://pub.dev/packages/very_good_cli) as a Flutter
application.

The project keeps the generated Very Good CLI environments, localization,
analysis, scripts, CI, and tests, then layers the prototype features on top with
feature-first Clean Architecture.

```sh
very_good create flutter_app pokedex_field_assistant \
--org-name com.kanto \
--application-id com.kanto.pokedex_field_assistant
```

## Project Setup

The [Flutter version manager (FVM)](https://fvm.app) is used to specify the
Flutter version and is defined in the [.fvmrc](.fvmrc) file.

To ensure that the correct version of Flutter is being used, run `fvm install`
then prefix any Flutter/Dart commands with `fvm` or run
`fvm global <channel/version>`.

Derry package is used for script management, enable by running:

```sh
dart pub global activate derry
```

To ensure that all required files are generated run:

```sh
derry build
``` 

## Run

Run the development flavor:

```sh
fvm flutter run --flavor development --target lib/main_development.dart
```

Other generated flavors are available:

```sh
fvm flutter run --flavor staging --target lib/main_staging.dart
fvm flutter run --flavor production --target lib/main_production.dart
```

The generated project supports iOS, Android, Web, macOS, and Windows. The coding
task will prioritize the mobile app experience.

## Validation

Run the full local validation before every commit and push:

```sh
fvm dart run derry validate
```

`derry validate` runs format checking, Flutter analyzer, dart_code_linter, and
the Very Good test runner with coverage reported for `lib`.

> See more scripts inside the `scripts` section of `pubspec.yaml`.

## Branching and Push Rules

This repository uses a lightweight GitFlow model from the start because the
challenge asks for a maintainable foundation that a future team can extend.

- `main` is the production-ready baseline and should be protected.
- `develop` is the integration branch for active development.
- `feature/*` branches are created from `develop` and merged back to `develop`
  by pull request.
- `hotfix/*` branches are created from `main` only for urgent production fixes,
  then merged back into both `main` and `develop`.
- Pull requests should target `develop` by default.
- Pull requests to `main` are only for release or hotfix promotion.
- Run `fvm dart run derry validate` before every push.
- Use conventional commits such as `chore:`, `feat:`, `fix:`, `test:`, `docs:`,
  and `refactor:`.
- Do not push generated caches, build outputs, signing files, local platform
  config, or secrets.

## Architecture Docs

- [Clean Architecture: Simplified and In-Depth Guide](https://medium.com/@DrunknCode/clean-architecture-simplified-and-in-depth-guide-026333c54454)
- [Very good layered architecture in Flutter](https://verygood.ventures/blog/very-good-flutter-architecture)

The accepted architecture and stack decisions are documented in:

- `docs/architecture-decision-record.md`.

Supporting challenge notes are kept in:

- `docs/interview-coding-task.md`

## Weather Recommendations

The weather recommendation flow uses Open-Meteo current weather for a selected
city and maps the conditions to a Pokemon type. This mapping is intentionally
heuristic for the prototype:

| Condition                                               | Recommended type |
| ------------------------------------------------------- | ---------------- |
| Thunderstorm weather codes `95`, `96`, `99`             | `electric`       |
| Rain, drizzle, or shower weather codes `51-67`, `80-82` | `water`          |
| Snow weather codes `71-77`, `85`, `86`                  | `ice`            |
| Fog weather codes `45`, `48`                            | `ghost`          |
| Temperature `>= 25°C`                                   | `fire`           |
| Temperature `<= 5°C`                                    | `ice`            |
| Wind speed `>= 35 km/h`                                 | `flying`         |
| Clear or mainly clear weather codes `0`, `1`            | `grass`          |
| Partly cloudy or overcast weather codes `2`, `3`        | `flying`         |
| Fallback                                                | `normal`         |

## Working With Translations

This project keeps the Very Good CLI localization setup. Source ARB files live
under `lib/core/l10n/arb`.

Generate localization files with:

```sh
fvm dart run derry gen-l10n
```

[coverage_badge]: coverage_badge.svg
[license_badge]: https://img.shields.io/badge/license-MIT-blue.svg
[license_link]: https://opensource.org/licenses/MIT
[very_good_analysis_badge]:
  https://img.shields.io/badge/style-very_good_analysis-B22C89.svg
[very_good_analysis_link]: https://pub.dev/packages/very_good_analysis
