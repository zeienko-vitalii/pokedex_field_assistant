import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:pokedex_field_assistant/features/bookmarks/domain/entities/bookmarked_pokemon.dart';
import 'package:pokedex_field_assistant/features/bookmarks/domain/failures/bookmark_failure.dart';
import 'package:pokedex_field_assistant/features/bookmarks/domain/repositories/bookmarks_repository.dart';
import 'package:pokedex_field_assistant/features/bookmarks/presentation/cubit/bookmarks_cubit.dart';
import 'package:pokedex_field_assistant/features/bookmarks/presentation/cubit/bookmarks_state.dart';
import 'package:result_dart/result_dart.dart';

class MockBookmarksRepository extends Mock implements BookmarksRepository {}

void main() {
  late MockBookmarksRepository repository;
  late BookmarksCubit cubit;

  final bookmark = BookmarkedPokemon(
    id: 1,
    name: 'bulbasaur',
    spriteUrl: 'https://img.test/bulbasaur.png',
    primaryType: 'grass',
    bookmarkedAt: DateTime.utc(2026, 4, 23),
  );

  setUp(() {
    repository = MockBookmarksRepository();
    cubit = BookmarksCubit(repository);
  });

  tearDown(() async {
    await cubit.close();
  });

  blocTest<BookmarksCubit, BookmarksState>(
    'emits loading then success when bookmarks exist',
    setUp: () {
      when(repository.watchBookmarks).thenAnswer((_) => const Stream.empty());
      when(repository.getBookmarks).thenAnswer(
        (_) async => Success([bookmark]),
      );
    },
    build: () => cubit,
    act: (cubit) => cubit.loadBookmarks(),
    expect: () => [
      const BookmarksState.loading(),
      BookmarksState.success(bookmarks: [bookmark]),
    ],
  );

  blocTest<BookmarksCubit, BookmarksState>(
    'emits loading then empty when there are no bookmarks',
    setUp: () {
      when(repository.watchBookmarks).thenAnswer((_) => const Stream.empty());
      when(repository.getBookmarks).thenAnswer((_) async => const Success([]));
    },
    build: () => cubit,
    act: (cubit) => cubit.loadBookmarks(),
    expect: () => const [
      BookmarksState.loading(),
      BookmarksState.empty(),
    ],
  );

  blocTest<BookmarksCubit, BookmarksState>(
    'emits failure when repository fails',
    setUp: () {
      when(repository.watchBookmarks).thenAnswer((_) => const Stream.empty());
      when(repository.getBookmarks).thenAnswer(
        (_) async => const Failure(BookmarkFailure('Failed bookmarks')),
      );
    },
    build: () => cubit,
    act: (cubit) => cubit.loadBookmarks(),
    expect: () => const [
      BookmarksState.loading(),
      BookmarksState.failure(message: 'Failed bookmarks'),
    ],
  );
}
