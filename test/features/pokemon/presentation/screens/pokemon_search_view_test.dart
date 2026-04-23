import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:pokedex_field_assistant/features/bookmarks/presentation/cubit/bookmarks_cubit.dart';
import 'package:pokedex_field_assistant/features/bookmarks/presentation/cubit/bookmarks_state.dart';
import 'package:pokedex_field_assistant/features/pokemon/domain/entities/pokemon_list_item.dart';
import 'package:pokedex_field_assistant/features/pokemon/presentation/cubit/pokemon_search_cubit.dart';
import 'package:pokedex_field_assistant/features/pokemon/presentation/cubit/pokemon_search_cubit_state.dart';
import 'package:pokedex_field_assistant/features/pokemon/presentation/screens/view/pokemon_search_view.dart';
import 'package:pokedex_field_assistant/features/weather_recommendations/domain/entities/weather_location.dart';
import 'package:pokedex_field_assistant/features/weather_recommendations/domain/entities/weather_recommendation.dart';

import '../../../../helpers/helpers.dart';

class _MockPokemonSearchCubit extends Mock implements PokemonSearchCubit {}

class _MockBookmarksCubit extends Mock implements BookmarksCubit {}

void main() {
  late _MockPokemonSearchCubit searchCubit;
  late _MockBookmarksCubit bookmarksCubit;

  const charmander = PokemonListItem(
    id: 4,
    name: 'charmander',
    url: 'https://pokeapi.co/api/v2/pokemon/4/',
    spriteUrl: 'https://img.test/charmander.png',
    primaryType: 'fire',
  );
  const recommendation = WeatherRecommendation(
    location: WeatherLocation.rome,
    temperatureCelsius: 28,
    windSpeedKmh: 10,
    weatherCode: 1,
    pokemonType: 'fire',
  );

  setUp(() {
    searchCubit = _MockPokemonSearchCubit();
    bookmarksCubit = _MockBookmarksCubit();

    when(() => searchCubit.close()).thenAnswer((_) async {});
    when(() => bookmarksCubit.close()).thenAnswer((_) async {});
    when(() => bookmarksCubit.state).thenReturn(const BookmarksState.empty());
    when(() => bookmarksCubit.stream).thenAnswer((_) => const Stream.empty());
  });

  testWidgets('weather button opens city dialog and selects location', (
    tester,
  ) async {
    when(
      () => searchCubit.state,
    ).thenReturn(const PokemonSearchCubitState.empty());
    when(() => searchCubit.stream).thenAnswer((_) => const Stream.empty());
    when(
      () => searchCubit.recommendByWeather(WeatherLocation.rome),
    ).thenAnswer((_) async {});

    await tester.pumpPokemonSearchView(
      searchCubit: searchCubit,
      bookmarksCubit: bookmarksCubit,
    );

    await tester.tap(find.text('Suggest by Weather'));
    await tester.pumpAndSettle();

    expect(find.text('Choose location'), findsOneWidget);
    expect(find.text('Rome'), findsOneWidget);
    expect(find.text('London'), findsOneWidget);
    expect(find.text('Tokyo'), findsOneWidget);

    await tester.tap(find.text('Rome'));
    await tester.pumpAndSettle();

    verify(
      () => searchCubit.recommendByWeather(WeatherLocation.rome),
    ).called(1);
  });

  testWidgets('renders weather recommendation summary', (tester) async {
    when(() => searchCubit.state).thenReturn(
      const PokemonSearchCubitState.success(
        query: 'fire',
        results: [charmander],
        recommendation: recommendation,
      ),
    );
    when(() => searchCubit.stream).thenAnswer((_) => const Stream.empty());

    await tester.pumpPokemonSearchView(
      searchCubit: searchCubit,
      bookmarksCubit: bookmarksCubit,
    );

    expect(find.text('Rome · 28°C · fire-type recommendation'), findsOneWidget);
    expect(find.text('charmander'), findsOneWidget);
  });
}

extension on WidgetTester {
  Future<void> pumpPokemonSearchView({
    required PokemonSearchCubit searchCubit,
    required BookmarksCubit bookmarksCubit,
  }) {
    return pumpApp(
      MultiBlocProvider(
        providers: [
          BlocProvider<PokemonSearchCubit>.value(value: searchCubit),
          BlocProvider<BookmarksCubit>.value(value: bookmarksCubit),
        ],
        child: const PokemonSearchView(),
      ),
    );
  }
}
