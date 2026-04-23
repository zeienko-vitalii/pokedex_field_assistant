import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:pokedex_field_assistant/features/pokemon/domain/entities/pokemon_list_item.dart';
import 'package:pokedex_field_assistant/features/pokemon/domain/failures/pokemon_failure.dart';
import 'package:pokedex_field_assistant/features/pokemon/domain/repositories/pokemon_repository.dart';
import 'package:pokedex_field_assistant/features/pokemon/presentation/cubit/pokemon_search_cubit.dart';
import 'package:pokedex_field_assistant/features/pokemon/presentation/cubit/pokemon_search_cubit_state.dart';
import 'package:pokedex_field_assistant/features/weather_recommendations/domain/entities/weather_location.dart';
import 'package:pokedex_field_assistant/features/weather_recommendations/domain/entities/weather_recommendation.dart';
import 'package:pokedex_field_assistant/features/weather_recommendations/domain/failures/weather_recommendation_failure.dart';
import 'package:pokedex_field_assistant/features/weather_recommendations/domain/repositories/weather_recommendations_repository.dart';
import 'package:result_dart/result_dart.dart';

class MockPokemonRepository extends Mock implements PokemonRepository {}

class MockWeatherRecommendationsRepository extends Mock
    implements WeatherRecommendationsRepository {}

void main() {
  late PokemonRepository pokemonRepository;
  late WeatherRecommendationsRepository weatherRepository;
  late PokemonSearchCubit cubit;

  const bulbasaur = PokemonListItem(
    id: 1,
    name: 'Bulbasaur',
    url: 'https://pokeapi.co/api/v2/pokemon/1/',
    spriteUrl: '',
    primaryType: '',
  );
  const charmander = PokemonListItem(
    id: 4,
    name: 'Charmander',
    url: 'https://pokeapi.co/api/v2/pokemon/4/',
    spriteUrl: '',
    primaryType: '',
  );

  const failure = PokemonFailure('Something went wrong');
  const recommendation = WeatherRecommendation(
    location: WeatherLocation.rome,
    temperatureCelsius: 28,
    windSpeedKmh: 10,
    weatherCode: 1,
    pokemonType: 'fire',
  );

  setUp(() {
    pokemonRepository = MockPokemonRepository();
    weatherRepository = MockWeatherRecommendationsRepository();
    cubit = PokemonSearchCubit(pokemonRepository, weatherRepository);
  });

  tearDown(() async {
    await cubit.close();
  });

  test('has initial state', () {
    expect(cubit.state, const PokemonSearchCubitState.initial());
  });

  group('loadInitialPokemon', () {
    blocTest<PokemonSearchCubit, PokemonSearchCubitState>(
      'emits [loading, success] when repository returns non-empty results',
      setUp: () {
        when(
          () => pokemonRepository.searchPokemon(''),
        ).thenAnswer(
          (_) async => const Success([bulbasaur, charmander]),
        );
      },
      build: () => cubit,
      act: (cubit) => cubit.loadInitialPokemon(),
      expect: () => [
        const PokemonSearchCubitState.loading(),
        const PokemonSearchCubitState.success(
          query: '',
          results: [bulbasaur, charmander],
        ),
      ],
      verify: (_) {
        verify(() => pokemonRepository.searchPokemon('')).called(1);
      },
    );

    blocTest<PokemonSearchCubit, PokemonSearchCubitState>(
      'emits [loading, empty] when repository returns empty results',
      setUp: () {
        when(
          () => pokemonRepository.searchPokemon(''),
        ).thenAnswer((_) async => const Success([]));
      },
      build: () => cubit,
      act: (cubit) => cubit.loadInitialPokemon(),
      expect: () => const [
        PokemonSearchCubitState.loading(),
        PokemonSearchCubitState.empty(),
      ],
      verify: (_) {
        verify(() => pokemonRepository.searchPokemon('')).called(1);
      },
    );

    blocTest<PokemonSearchCubit, PokemonSearchCubitState>(
      'emits [loading, failure] when repository returns failure',
      setUp: () {
        when(
          () => pokemonRepository.searchPokemon(''),
        ).thenAnswer(
          (_) async => const Failure(failure),
        );
      },
      build: () => cubit,
      act: (cubit) => cubit.loadInitialPokemon(),
      expect: () => [
        const PokemonSearchCubitState.loading(),
        const PokemonSearchCubitState.failure(
          message: 'Something went wrong',
        ),
      ],
      verify: (_) {
        verify(() => pokemonRepository.searchPokemon('')).called(1);
      },
    );
  });

  group('searchPokemon', () {
    const query = 'char';

    blocTest<PokemonSearchCubit, PokemonSearchCubitState>(
      'emits [loading, success] with query when '
      'repository returns non-empty results',
      setUp: () {
        when(
          () => pokemonRepository.searchPokemon(query),
        ).thenAnswer(
          (_) async => const Success([charmander]),
        );
      },
      build: () => cubit,
      act: (cubit) => cubit.searchPokemon(query),
      expect: () => [
        const PokemonSearchCubitState.loading(),
        const PokemonSearchCubitState.success(
          query: query,
          results: [charmander],
        ),
      ],
      verify: (_) {
        verify(() => pokemonRepository.searchPokemon(query)).called(1);
      },
    );

    blocTest<PokemonSearchCubit, PokemonSearchCubitState>(
      'emits [loading, empty] when repository returns empty results',
      setUp: () {
        when(
          () => pokemonRepository.searchPokemon(query),
        ).thenAnswer((_) async => const Success([]));
      },
      build: () => cubit,
      act: (cubit) => cubit.searchPokemon(query),
      expect: () => const [
        PokemonSearchCubitState.loading(),
        PokemonSearchCubitState.empty(),
      ],
      verify: (_) {
        verify(() => pokemonRepository.searchPokemon(query)).called(1);
      },
    );

    blocTest<PokemonSearchCubit, PokemonSearchCubitState>(
      'emits [loading, failure] when repository returns failure',
      setUp: () {
        when(
          () => pokemonRepository.searchPokemon(query),
        ).thenAnswer(
          (_) async => const Failure(failure),
        );
      },
      build: () => cubit,
      act: (cubit) => cubit.searchPokemon(query),
      expect: () => [
        const PokemonSearchCubitState.loading(),
        const PokemonSearchCubitState.failure(
          message: 'Something went wrong',
        ),
      ],
      verify: (_) {
        verify(() => pokemonRepository.searchPokemon(query)).called(1);
      },
    );
  });

  group('recommendByWeather', () {
    blocTest<PokemonSearchCubit, PokemonSearchCubitState>(
      'emits [loading, success] with recommendation and type results',
      setUp: () {
        when(
          () => weatherRepository.recommendForLocation(WeatherLocation.rome),
        ).thenAnswer(
          (_) async => const Success(recommendation),
        );
        when(
          () => pokemonRepository.searchPokemonByType('fire'),
        ).thenAnswer(
          (_) async => const Success([charmander]),
        );
      },
      build: () => cubit,
      act: (cubit) => cubit.recommendByWeather(WeatherLocation.rome),
      expect: () => [
        const PokemonSearchCubitState.loading(),
        const PokemonSearchCubitState.success(
          query: 'fire',
          results: [charmander],
          recommendation: recommendation,
        ),
      ],
      verify: (_) {
        verify(
          () => weatherRepository.recommendForLocation(WeatherLocation.rome),
        ).called(1);
        verify(() => pokemonRepository.searchPokemonByType('fire')).called(1);
      },
    );

    blocTest<PokemonSearchCubit, PokemonSearchCubitState>(
      'emits [loading, failure] when weather recommendation fails',
      setUp: () {
        when(
          () => weatherRepository.recommendForLocation(WeatherLocation.rome),
        ).thenAnswer(
          (_) async => const Failure(
            WeatherRecommendationFailure('Failed weather recommendation'),
          ),
        );
      },
      build: () => cubit,
      act: (cubit) => cubit.recommendByWeather(WeatherLocation.rome),
      expect: () => const [
        PokemonSearchCubitState.loading(),
        PokemonSearchCubitState.failure(
          message: 'Failed weather recommendation',
        ),
      ],
      verify: (_) {
        verify(
          () => weatherRepository.recommendForLocation(WeatherLocation.rome),
        ).called(1);
        verifyNever(() => pokemonRepository.searchPokemonByType(any()));
      },
    );

    blocTest<PokemonSearchCubit, PokemonSearchCubitState>(
      'emits [loading, failure] when type search fails',
      setUp: () {
        when(
          () => weatherRepository.recommendForLocation(WeatherLocation.rome),
        ).thenAnswer(
          (_) async => const Success(recommendation),
        );
        when(
          () => pokemonRepository.searchPokemonByType('fire'),
        ).thenAnswer(
          (_) async => const Failure(failure),
        );
      },
      build: () => cubit,
      act: (cubit) => cubit.recommendByWeather(WeatherLocation.rome),
      expect: () => const [
        PokemonSearchCubitState.loading(),
        PokemonSearchCubitState.failure(message: 'Something went wrong'),
      ],
    );
  });
}
