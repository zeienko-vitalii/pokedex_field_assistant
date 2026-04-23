import 'package:flutter_test/flutter_test.dart';
import 'package:pokedex_field_assistant/features/bookmarks/data/datasources/bookmarks_local_data_source.dart';
import 'package:pokedex_field_assistant/features/bookmarks/data/dtos/bookmarked_pokemon_dto.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  late SharedPreferences preferences;
  late BookmarksLocalDataSource dataSource;

  final bookmark = BookmarkedPokemonDto(
    id: 1,
    name: 'bulbasaur',
    spriteUrl: 'https://img.test/bulbasaur.png',
    primaryType: 'grass',
    bookmarkedAt: DateTime.utc(2026, 4, 23),
  );

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    preferences = await SharedPreferences.getInstance();
    dataSource = BookmarksLocalDataSourceImpl(preferences);
  });

  test('returns an empty list when no bookmarks are stored', () async {
    final bookmarks = await dataSource.getBookmarks();

    expect(bookmarks, isEmpty);
  });

  test('saves bookmarks as json and reads them back', () async {
    await dataSource.saveBookmarks([bookmark]);

    final bookmarks = await dataSource.getBookmarks();

    expect(bookmarks, equals([bookmark]));
  });

  test('removes bookmark by id', () async {
    await dataSource.saveBookmarks([bookmark]);

    await dataSource.removeBookmark(1);

    expect(await dataSource.getBookmarks(), isEmpty);
  });
}
