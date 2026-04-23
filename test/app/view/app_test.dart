import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:pokedex_field_assistant/app/app.dart';
import 'package:pokedex_field_assistant/core/di/di.dart';
import 'package:pokedex_field_assistant/features/pokemon/presentation/cubit/pokemon_search_cubit_cubit.dart';
import 'package:pokedex_field_assistant/features/pokemon/presentation/cubit/pokemon_search_cubit_state.dart';
import 'package:pokedex_field_assistant/features/pokemon/presentation/screens/pokemon_search_screen.dart';

class MockPokemonSearchCubitCubit extends Mock
    implements PokemonSearchCubitCubit {}

void main() {
  late MockPokemonSearchCubitCubit mockPokemonSearchCubitCubit;

  setUp(() async {
    // Ensure a clean DI state and register a fake version provider.
    await getIt.reset();
    mockPokemonSearchCubitCubit = MockPokemonSearchCubitCubit();

    when(() => mockPokemonSearchCubitCubit.state).thenReturn(
      const PokemonSearchCubitState.initial(),
    );
    when(() => mockPokemonSearchCubitCubit.stream).thenAnswer(
      (_) => Stream.value(const PokemonSearchCubitState.initial()),
    );
    when(() => mockPokemonSearchCubitCubit.loadInitialPokemon()).thenAnswer(
      (_) async => Future.value(),
    );
    when(() => mockPokemonSearchCubitCubit.close()).thenAnswer(
      (_) async => Future.value(),
    );

    getIt.registerSingleton<PokemonSearchCubitCubit>(
      mockPokemonSearchCubitCubit,
    );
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
