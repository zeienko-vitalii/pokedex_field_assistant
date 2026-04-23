import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:pokedex_field_assistant/features/pokemon/domain/entities/pokemon_details.dart';
import 'package:pokedex_field_assistant/features/pokemon/domain/entities/pokemon_stat.dart';
import 'package:pokedex_field_assistant/features/pokemon/domain/failures/pokemon_failure.dart';
import 'package:pokedex_field_assistant/features/pokemon/domain/repositories/pokemon_repository.dart';
import 'package:pokedex_field_assistant/features/pokemon/presentation/cubit/pokemon_detail_cubit.dart';
import 'package:pokedex_field_assistant/features/pokemon/presentation/cubit/pokemon_detail_state.dart';
import 'package:result_dart/result_dart.dart';

class MockPokemonRepository extends Mock implements PokemonRepository {}

void main() {
  late MockPokemonRepository repository;
  late PokemonDetailCubit cubit;

  // Replace with your real fixture/entity
  const fakePokemonDetails = PokemonDetails(
    id: 1,
    spriteUrl: '',
    name: 'bulbasaur',
    height: 7,
    weight: 69,
    types: ['grass', 'poison'],
    abilities: ['overgrow', 'chlorophyll'],
    stats: [PokemonStat(name: 'hp', baseValue: 45)],
  );
  const fakeFailureMessage = PokemonFailure('Something went wrong');

  setUp(() {
    repository = MockPokemonRepository();
    cubit = PokemonDetailCubit(repository);
  });

  tearDown(() async {
    await cubit.close();
  });

  test('initial state is initial', () {
    expect(cubit.state, const PokemonDetailState.initial());
  });

  blocTest<PokemonDetailCubit, PokemonDetailState>(
    'emits [loading, success] when repository returns details',
    setUp: () {
      when(() => repository.getPokemonDetails('bulbasaur')).thenAnswer(
        (_) async => const Success(fakePokemonDetails),
      );
    },
    build: () => cubit,
    act: (cubit) => cubit.loadPokemonDetails('bulbasaur'),
    expect: () => [
      const PokemonDetailState.loading(),
      const PokemonDetailState.success(pokemon: fakePokemonDetails),
    ],
    verify: (_) {
      verify(() => repository.getPokemonDetails('bulbasaur')).called(1);
    },
  );

  blocTest<PokemonDetailCubit, PokemonDetailState>(
    'emits [loading, failure] when repository returns failure',
    setUp: () {
      when(() => repository.getPokemonDetails('bulbasaur')).thenAnswer(
        (_) async => const Failure(fakeFailureMessage),
      );
    },
    build: () => cubit,
    act: (cubit) => cubit.loadPokemonDetails('bulbasaur'),
    expect: () => [
      const PokemonDetailState.loading(),
      PokemonDetailState.failure(message: fakeFailureMessage.message),
    ],
    verify: (_) {
      verify(() => repository.getPokemonDetails('bulbasaur')).called(1);
    },
  );

  blocTest<PokemonDetailCubit, PokemonDetailState>(
    'emits loading again when loadPokemonDetails is called twice',
    setUp: () {
      when(() => repository.getPokemonDetails('bulbasaur')).thenAnswer(
        (_) async => const Success(fakePokemonDetails),
      );
    },
    build: () => cubit,
    act: (cubit) async {
      await cubit.loadPokemonDetails('bulbasaur');
      await cubit.loadPokemonDetails('bulbasaur');
    },
    expect: () => [
      const PokemonDetailState.loading(),
      const PokemonDetailState.success(pokemon: fakePokemonDetails),
      const PokemonDetailState.loading(),
      const PokemonDetailState.success(pokemon: fakePokemonDetails),
    ],
  );
}
