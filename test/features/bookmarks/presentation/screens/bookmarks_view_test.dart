import 'package:bloc_test/bloc_test.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:pokedex_field_assistant/features/bookmarks/domain/entities/bookmarked_pokemon.dart';
import 'package:pokedex_field_assistant/features/bookmarks/presentation/cubit/bookmarks_cubit.dart';
import 'package:pokedex_field_assistant/features/bookmarks/presentation/cubit/bookmarks_state.dart';
import 'package:pokedex_field_assistant/features/bookmarks/presentation/screens/view/bookmarks_view.dart';

import '../../../../helpers/helpers.dart';

class MockBookmarksCubit extends MockCubit<BookmarksState>
    implements BookmarksCubit {}

void main() {
  late MockBookmarksCubit cubit;

  final bookmark = BookmarkedPokemon(
    id: 1,
    name: 'bulbasaur',
    spriteUrl: null,
    primaryType: 'grass',
    bookmarkedAt: DateTime.utc(2026, 4, 23),
  );

  setUp(() {
    cubit = MockBookmarksCubit();
  });

  tearDown(() async {
    await cubit.close();
  });

  testWidgets('renders empty state', (tester) async {
    when(() => cubit.state).thenReturn(const BookmarksState.empty());
    when(() => cubit.stream).thenAnswer(
      (_) => const Stream<BookmarksState>.empty(),
    );

    await tester.pumpApp(
      BlocProvider<BookmarksCubit>.value(
        value: cubit,
        child: const BookmarksView(),
      ),
    );

    expect(find.text('No saved Pokemon yet'), findsOneWidget);
  });

  testWidgets('renders saved pokemon', (tester) async {
    when(() => cubit.state).thenReturn(
      BookmarksState.success(bookmarks: [bookmark]),
    );
    when(() => cubit.stream).thenAnswer(
      (_) => const Stream<BookmarksState>.empty(),
    );

    await tester.pumpApp(
      BlocProvider<BookmarksCubit>.value(
        value: cubit,
        child: const BookmarksView(),
      ),
    );

    expect(find.text('bulbasaur'), findsOneWidget);
    expect(find.text('grass'), findsOneWidget);
    expect(find.byIcon(Icons.chevron_right), findsOneWidget);
  });
}
