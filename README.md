# Pokedex Field Assistant

<!-- ![coverage][coverage_badge] -->

[![style: very good analysis][very_good_analysis_badge]][very_good_analysis_link]
[![License: MIT][license_badge]][license_link]

Pokedex Field Assistant is a Flutter coding-task prototype for Kanto field
researchers. It lets users search Pokemon with PokéAPI, inspect details,
bookmark interesting specimens, and request weather-based recommendations.

## Setup

The project pins Flutter with [FVM](https://fvm.app) in [.fvmrc](.fvmrc).

```sh
fvm install
fvm flutter pub get
fvm dart run derry build
```

`derry build` regenerates localization, routing, dependency injection, Freezed,
and JSON serialization outputs.

## Run

Run the development flavor:

```sh
fvm flutter run --flavor development --target lib/main_development.dart
```

Other flavors:

```sh
fvm flutter run --flavor staging --target lib/main_staging.dart
fvm flutter run --flavor production --target lib/main_production.dart
```

The app targets the mobile experience for this challenge.

## Screenshots

| Search | Details | Weather recommendations |
| --- | --- | --- |
| ![Search screen](docs/screenshots/search.png) | ![Details screen](docs/screenshots/details.png) | ![Weather recommendations](docs/screenshots/weather-recommendations.png) |

## Test and Coverage

Run the full local gate:

```sh
fvm dart run derry validate
```

Run tests with coverage:

```sh
fvm dart run derry test
```

Coverage is written to `coverage/lcov.info`. If `genhtml` is installed, this
helper builds an HTML report:

```sh
fvm dart run derry tc
```

## Architecture Overview

The app uses feature-first Clean Architecture:

- `pokemon`: search, enriched list results, and detail loading.
- `bookmarks`: saved Pokemon snapshots backed by `shared_preferences`.
- `weather_recommendations`: Open-Meteo current weather mapped to Pokemon type
  suggestions.
- `core`: shared routing, dependency injection, network setup, localization,
  and logging.

Repositories return `ResultDart` values and keep transport details inside the
data layer. The PokéAPI client returns typed DTOs instead of raw Dio responses,
and the repositories map DTOs into domain models for presentation.

## State Management

The app uses Cubits from `bloc`/`flutter_bloc` because the screen flows are
asynchronous but straightforward: load, search, toggle, or recommend. Freezed
states make loading, success, empty, and failure states explicit and testable.

`bloc_test` covers Cubit transitions. `get_it` with `injectable` centralizes
composition so future features can add services without spreading construction
logic across widgets.

## Notes and Trade-offs

- PokéAPI has no true partial-name search endpoint, so the app fetches an index
  and filters names client-side.
- List images and primary types require detail calls for visible results.
  Runtime detail caching reduces repeated API work during a session.
- Bookmarks are persisted as lightweight snapshots. General API cache data is
  runtime-only.
- Weather recommendations use fixed cities and a simple heuristic rather than
  device location or scientific matching.
- Development used short-lived `feature/*` branches, conventional commits, and
  PR checks to reflect the task backstory.
- Integration tests and richer offline/error recovery are deferred.

Weather mapping:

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

## References

- [Architecture decision record](docs/architecture-decision-record.md)
- [Interview coding task](docs/interview-coding-task.md)

[coverage_badge]: coverage_badge.svg
[license_badge]: https://img.shields.io/badge/license-MIT-blue.svg
[license_link]: https://opensource.org/licenses/MIT
[very_good_analysis_badge]:
  https://img.shields.io/badge/style-very_good_analysis-B22C89.svg
[very_good_analysis_link]: https://pub.dev/packages/very_good_analysis
