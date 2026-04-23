import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:pokedex_field_assistant/features/pokemon/domain/entities/pokemon_list_item.dart';
import 'package:pokedex_field_assistant/features/pokemon/domain/failures/pokemon_failure.dart';
import 'package:pokedex_field_assistant/features/pokemon/domain/repositories/pokemon_repository.dart';
import 'package:pokedex_field_assistant/features/pokemon/presentation/cubit/pokemon_search_cubit.dart';
import 'package:pokedex_field_assistant/features/pokemon/presentation/cubit/pokemon_search_cubit_state.dart';
import 'package:result_dart/result_dart.dart';

class MockPokemonRepository extends Mock implements PokemonRepository {}

void main() {
  late PokemonRepository pokemonRepository;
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

  setUp(() {
    pokemonRepository = MockPokemonRepository();
    cubit = PokemonSearchCubit(pokemonRepository);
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
}
