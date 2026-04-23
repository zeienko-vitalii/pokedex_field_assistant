import 'dart:convert';

import 'package:injectable/injectable.dart';
import 'package:pokedex_field_assistant/features/bookmarks/data/dtos/bookmarked_pokemon_dto.dart';
import 'package:shared_preferences/shared_preferences.dart';

abstract interface class BookmarksLocalDataSource {
  Future<List<BookmarkedPokemonDto>> getBookmarks();

  Future<void> saveBookmarks(List<BookmarkedPokemonDto> bookmarks);

  Future<void> saveBookmark(BookmarkedPokemonDto bookmark);

  Future<void> removeBookmark(int id);
}

@LazySingleton(as: BookmarksLocalDataSource)
final class BookmarksLocalDataSourceImpl implements BookmarksLocalDataSource {
  const BookmarksLocalDataSourceImpl(this._preferences);

  static const String _storageKey = 'research_bookmarks';

  final SharedPreferences _preferences;

  @override
  Future<List<BookmarkedPokemonDto>> getBookmarks() async {
    final rawBookmarks = _preferences.getString(_storageKey);
    if (rawBookmarks == null || rawBookmarks.isEmpty) {
      return [];
    }

    final decoded = jsonDecode(rawBookmarks);
    if (decoded is! List<Object?>) {
      throw const FormatException('Stored bookmarks must be a list.');
    }

    return decoded
        .map((item) => BookmarkedPokemonDto.fromJson(_readObject(item)))
        .toList(growable: false);
  }

  @override
  Future<void> saveBookmarks(List<BookmarkedPokemonDto> bookmarks) async {
    final encoded = jsonEncode(
      bookmarks.map((bookmark) => bookmark.toJson()).toList(growable: false),
    );
    await _preferences.setString(_storageKey, encoded);
  }

  @override
  Future<void> saveBookmark(BookmarkedPokemonDto bookmark) async {
    final bookmarks = await getBookmarks();
    final nextBookmarks = [
      ...bookmarks.where((item) => item.id != bookmark.id),
      bookmark,
    ];
    await saveBookmarks(nextBookmarks);
  }

  @override
  Future<void> removeBookmark(int id) async {
    final bookmarks = await getBookmarks();
    await saveBookmarks(
      bookmarks.where((bookmark) => bookmark.id != id).toList(growable: false),
    );
  }

  Map<String, dynamic> _readObject(Object? value) {
    if (value is Map<String, dynamic>) {
      return value;
    }

    throw const FormatException('Stored bookmark must be an object.');
  }
}
