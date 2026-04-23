import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:pokedex_field_assistant/features/bookmarks/data/datasources/bookmarks_local_data_source.dart';
import 'package:pokedex_field_assistant/features/bookmarks/data/mappers/bookmarked_pokemon_mapper.dart';
import 'package:pokedex_field_assistant/features/bookmarks/data/repositories/bookmarks_repository_impl.dart';
import 'package:pokedex_field_assistant/features/bookmarks/domain/entities/bookmarked_pokemon.dart';
import 'package:pokedex_field_assistant/features/bookmarks/domain/failures/bookmark_failure.dart';
import 'package:pokedex_field_assistant/features/bookmarks/domain/repositories/bookmarks_repository.dart';

class MockBookmarksLocalDataSource extends Mock
    implements BookmarksLocalDataSource {}

void main() {
  late MockBookmarksLocalDataSource dataSource;
  late BookmarksRepository repository;

  final bookmark = BookmarkedPokemon(
    id: 1,
    name: 'bulbasaur',
    spriteUrl: 'https://img.test/bulbasaur.png',
    primaryType: 'grass',
    bookmarkedAt: DateTime.utc(2026, 4, 23),
  );

  setUp(() {
    dataSource = MockBookmarksLocalDataSource();
    repository = BookmarksRepositoryImpl(dataSource);
  });

  test('toggleBookmark saves when bookmark is missing', () async {
    when(dataSource.getBookmarks).thenAnswer((_) async => []);
    when(() => dataSource.saveBookmark(bookmark.toDto())).thenAnswer(
      (_) async {},
    );

    final result = await repository.toggleBookmark(bookmark);

    expect(result.getOrThrow(), isTrue);
    verify(() => dataSource.saveBookmark(bookmark.toDto())).called(1);
  });

  test('toggleBookmark removes when bookmark exists', () async {
    when(dataSource.getBookmarks).thenAnswer(
      (_) async => [bookmark.toDto()],
    );
    when(() => dataSource.removeBookmark(1)).thenAnswer((_) async {});

    final result = await repository.toggleBookmark(bookmark);

    expect(result.getOrThrow(), isFalse);
    verify(() => dataSource.removeBookmark(1)).called(1);
  });

  test('watchBookmarks emits updated lists after save', () async {
    when(dataSource.getBookmarks).thenAnswer((_) async => []);
    when(() => dataSource.saveBookmark(bookmark.toDto())).thenAnswer(
      (_) async {},
    );

    final streamExpectation = expectLater(
      repository.watchBookmarks(),
      emits([bookmark]),
    );
    await repository.toggleBookmark(bookmark);

    await streamExpectation;
  });

  test('maps datasource exceptions to BookmarkFailure', () async {
    when(dataSource.getBookmarks).thenThrow(Exception('storage failed'));

    final result = await repository.getBookmarks();

    expect(result.exceptionOrNull(), isA<BookmarkFailure>());
  });
}
