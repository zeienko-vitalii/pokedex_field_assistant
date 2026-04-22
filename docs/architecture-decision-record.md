# ADR: Architecture and Tech Stack for Pokédex Field Assistant

Status: Accepted

Date: 2026-04-22

## Context

This project is a 48-hour Flutter coding challenge for a prototype mobile app.
The app must search Pokemon through PokéAPI, show list results with images, open
Pokemon details, and include the bonus bookmark and weather recommendation
features.

The reviewers will evaluate architecture, state management, testability, tests,
and way of working. The architecture therefore needs to be clear and extensible,
but not so heavy that setup work takes priority over the user-facing prototype.

This ADR is the source of truth for the chosen architecture and tech stack.

## Decision

### Project structure

- Scaffold the project with `very_good create`.
- Keep the generated development, staging, and production environments.
- Keep the generated localization setup, but only actively configure what the
  prototype needs.
- Use feature-first Clean Architecture:
  - `pokemon` for search, list, and details.
  - `bookmarks` for saved Pokemon.
  - `weather_recommendations` for Open-Meteo suggestions.
- Within each feature, use `presentation`, `domain`, and `data` layers where
  they add clear boundaries.
- Use shared core modules only for cross-cutting concerns such as routing,
  network configuration, dependency injection, failures, and reusable widgets.

### State, navigation, and dependency wiring

- Use `bloc` and `flutter_bloc` for presentation state.
- Prefer Cubits for straightforward screen flows and Bloc where event history or
  richer event semantics are useful.
- Test state transitions with `bloc_test`.
- Use `go_router` with `go_router_builder` for typed navigation between Search,
  Detail, and Bookmarks screens.
- Use `get_it` with `injectable` for dependency registration.
- Accept `build_runner` code generation for routing, dependency injection,
  immutable models, and JSON parsing.

### Data and persistence

- Use `Dio` for HTTP calls to PokéAPI and Open-Meteo.
- Use `freezed` for immutable DTOs, domain value objects, and UI states.
- Use `json_serializable` for API response parsing.
- Use `result_dart` for explicit success and failure results from repositories
  and use cases.
- Use `shared_preferences` for bookmark persistence through a dedicated local
  datasource.
- Persist bookmarks as lightweight Pokemon identifiers and display snapshots,
  not as hydrated UI state.
- Keep runtime-only in-memory caches for the Pokemon index and recently fetched
  detail records where this avoids repeated API work.
- Do not persist general API cache data in the prototype. Bookmarks are the only
  persisted domain data.

### Pokemon search and details

- PokéAPI does not provide a true partial-name search endpoint.
- Fetch the Pokemon index from `/pokemon?limit=200&offset=0` during the search
  flow and show the first 100 Pokemon by default.
- Support partial-name search by filtering the fetched index client-side.
- Fetch detail data by Pokemon name or ID for selected Pokemon and for list
  items that need type and sprite information.
- Detail data should expose at least image, types, height, weight, abilities,
  and base stats.
- List rows should show name, primary type, and thumbnail image.

### Weather recommendations

- Use Open-Meteo for current weather data without requiring an API key.
- Use fixed coordinates or a simple configurable coordinate value for the
  prototype.
- Map current weather conditions to a Pokemon type keyword.
- Reuse the Pokemon search/list pipeline to display the recommended Pokemon.
- Keep the weather-to-type mapping simple and documented in the README.

### Quality and process

- Use FVM to pin the Flutter SDK version in `.fvmrc`.
- Use `very_good_analysis` and `dart_code_linter` for static analysis.
- Use `derry` scripts for repeatable local and CI commands:
  - format check
  - analyze
  - test
  - code generation
- Use `mocktail` for mocks in tests.
- Use `flutter_test` for unit and widget tests.
- Use `bloc_test` for Cubit and Bloc tests.
- Use a lightweight two-branch GitFlow model:
  - `main` is the production-ready baseline.
  - `develop` is the integration branch for active development.
  - `feature/*` branches are created from and merged back into `develop`.
  - `hotfix/*` branches are created from `main` and merged back into both
    `main` and `develop`.
- Use conventional commits, PR and issue templates, and basic GitHub Actions.

## Rationale

`very_good create` provides a strong baseline for app structure, analysis,
environments, and localization. Keeping its generated environment and
localization setup gives a professional starting point while the ADR limits
active usage to what the prototype actually needs.

Feature-first Clean Architecture keeps the app easy to discuss in the interview:
the Pokemon, bookmark, and weather concerns are separate, but they still share
common infrastructure where appropriate.

Bloc/Cubit is a good fit for asynchronous search, detail loading, bookmarks, and
weather recommendation flows. It also gives clear, testable state transitions
with `bloc_test`.

`shared_preferences` is enough for bookmarks because the persisted data is small
and simple. A dedicated local datasource keeps persistence as domain data rather
than mixing it into hydrated presentation state.

`go_router_builder` and `injectable` add code generation, but they are accepted
deliberately to demonstrate typed navigation and scalable dependency wiring.
The generated setup must stay small and focused so it does not obscure the
feature implementation.

The explicit PokéAPI search strategy is required because partial-name search is
not supported server-side. Fetching an index and filtering client-side makes the
behavior predictable and easy to test.

FVM keeps local development and CI on the same Flutter SDK version. This reduces
environment drift during review and gives future contributors a deterministic
setup path.

The challenge backstory describes an organization recovering from poor
engineering practices, including developers pushing directly to main. A
lightweight two-branch GitFlow model is therefore intentional: it introduces a
production baseline and an integration branch without adding a permanent branch
for every generated app environment.

## Consequences

- The codebase will include code generation, so contributors must run the
  documented generation command after changing routes, injectable dependencies,
  Freezed classes, or JSON DTOs.
- The app will have more setup than a minimal Flutter prototype, but each tool
  has a defined role in architecture, testing, routing, or maintainability.
- The bookmark implementation remains intentionally small and can later be
  replaced by Hive, Isar, Drift, or another local database if saved data becomes
  more complex.
- Runtime caches improve responsiveness during a session but are not a source of
  persisted truth.
- Weather recommendations are intentionally heuristic. The mapping should be
  documented as product reasoning, not as a scientific model.
- The process has slightly more ceremony than a one-person prototype, but that
  ceremony is aligned with the task's maintainability requirements.

## Rejected / Deferred Options

- **Single-branch workflow**: rejected because it does not address the challenge
  backstory around direct pushes to main and poor team process.
- **Full classic GitFlow with permanent environment branches**: rejected because
  the app already has development, staging, and production flavors. `main` and
  `develop` are enough for the prototype, with release or hotfix branches used
  only when needed.
- **hydrated_bloc for bookmarks**: rejected because bookmarks are domain data,
  not presentation state.
- **Full persisted API cache**: deferred because it increases complexity beyond
  the prototype requirements.
- **Integration tests**: deferred unless time remains after unit, Bloc, and
  widget coverage for the core flows.
- **Package-level modularization**: deferred until the app grows beyond a small
  prototype.
- **Flutter asset generation with `flutter_gen`**: deferred until the app has
  custom local assets that justify generated accessors.
