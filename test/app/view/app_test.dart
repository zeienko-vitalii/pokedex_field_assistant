import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:pokedex_field_assistant/app/app.dart';
import 'package:pokedex_field_assistant/core/di/di.dart';
import 'package:pokedex_field_assistant/features/pokemon/presentation/cubit/pokemon_search_cubit.dart';
import 'package:pokedex_field_assistant/features/pokemon/presentation/cubit/pokemon_search_cubit_state.dart';
import 'package:pokedex_field_assistant/features/pokemon/presentation/screens/pokemon_search_screen.dart';

class MockPokemonSearchCubit extends Mock implements PokemonSearchCubit {}

void main() {
  late MockPokemonSearchCubit mockPokemonSearchCubit;

  setUp(() async {
    // Ensure a clean DI state and register a fake version provider.
    await getIt.reset();
    mockPokemonSearchCubit = MockPokemonSearchCubit();

    when(() => mockPokemonSearchCubit.state).thenReturn(
      const PokemonSearchCubitState.initial(),
    );
    when(() => mockPokemonSearchCubit.stream).thenAnswer(
      (_) => Stream.value(const PokemonSearchCubitState.initial()),
    );
    when(() => mockPokemonSearchCubit.loadInitialPokemon()).thenAnswer(
      (_) async => Future.value(),
    );
    when(() => mockPokemonSearchCubit.close()).thenAnswer(
      (_) async => Future.value(),
    );

    getIt.registerSingleton<PokemonSearchCubit>(mockPokemonSearchCubit);
  });

  tearDown(() async {
    await getIt.reset();
  });

  group('App', () {
    testWidgets('renders', (tester) async {
      await tester.pumpWidget(const App());
      expect(find.byType(PokemonSearchScreen), findsOneWidget);
    });
  });
}
