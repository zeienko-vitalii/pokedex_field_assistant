import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:pokedex_field_assistant/features/bookmarks/domain/entities/bookmarked_pokemon.dart';
import 'package:pokedex_field_assistant/features/bookmarks/domain/repositories/bookmarks_repository.dart';
import 'package:pokedex_field_assistant/features/bookmarks/presentation/cubit/bookmark_status_cubit.dart';
import 'package:pokedex_field_assistant/features/bookmarks/presentation/cubit/bookmark_status_state.dart';
import 'package:result_dart/result_dart.dart';

class MockBookmarksRepository extends Mock implements BookmarksRepository {}

void main() {
  late MockBookmarksRepository repository;
  late BookmarkStatusCubit cubit;

  final bookmark = BookmarkedPokemon(
    id: 1,
    name: 'bulbasaur',
    spriteUrl: 'https://img.test/bulbasaur.png',
    primaryType: 'grass',
    bookmarkedAt: DateTime.utc(2026, 4, 23),
  );

  setUp(() {
    repository = MockBookmarksRepository();
    cubit = BookmarkStatusCubit(repository);
  });

  tearDown(() async {
    await cubit.close();
  });

  blocTest<BookmarkStatusCubit, BookmarkStatusState>(
    'loads saved state for a pokemon',
    setUp: () {
      when(() => repository.isBookmarked(1)).thenAnswer(
        (_) async => const Success(true),
      );
    },
    build: () => cubit,
    act: (cubit) => cubit.loadStatus(1),
    expect: () => const [
      BookmarkStatusState.loading(),
      BookmarkStatusState.success(isBookmarked: true),
    ],
  );

  blocTest<BookmarkStatusCubit, BookmarkStatusState>(
    'toggles bookmark and emits updated saved state',
    setUp: () {
      when(() => repository.toggleBookmark(bookmark)).thenAnswer(
        (_) async => const Success(true),
      );
    },
    build: () => cubit,
    act: (cubit) => cubit.toggleBookmark(bookmark),
    expect: () => const [
      BookmarkStatusState.loading(),
      BookmarkStatusState.success(isBookmarked: true),
    ],
  );
}
