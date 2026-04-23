import 'dart:async';

import 'package:injectable/injectable.dart';
import 'package:pokedex_field_assistant/features/bookmarks/data/datasources/bookmarks_local_data_source.dart';
import 'package:pokedex_field_assistant/features/bookmarks/data/mappers/bookmarked_pokemon_mapper.dart';
import 'package:pokedex_field_assistant/features/bookmarks/domain/entities/bookmarked_pokemon.dart';
import 'package:pokedex_field_assistant/features/bookmarks/domain/failures/bookmark_failure.dart';
import 'package:pokedex_field_assistant/features/bookmarks/domain/repositories/bookmarks_repository.dart';
import 'package:result_dart/result_dart.dart';

@LazySingleton(as: BookmarksRepository)
final class BookmarksRepositoryImpl implements BookmarksRepository {
  BookmarksRepositoryImpl(this._localDataSource);

  final BookmarksLocalDataSource _localDataSource;
  final StreamController<List<BookmarkedPokemon>> _bookmarksController =
      StreamController<List<BookmarkedPokemon>>.broadcast();

  @override
  Stream<List<BookmarkedPokemon>> watchBookmarks() {
    return _bookmarksController.stream;
  }

  @override
  Future<ResultDart<List<BookmarkedPokemon>, BookmarkFailure>>
  getBookmarks() async {
    try {
      final bookmarks = await _readBookmarks();
      return Success(bookmarks);
    } on Object catch (error) {
      return Failure(BookmarkFailure('Failed bookmarks', cause: error));
    }
  }

  @override
  Future<ResultDart<bool, BookmarkFailure>> isBookmarked(int id) async {
    try {
      final bookmarks = await _readBookmarks();
      return Success(bookmarks.any((bookmark) => bookmark.id == id));
    } on Object catch (error) {
      return Failure(BookmarkFailure('Failed bookmark status', cause: error));
    }
  }

  @override
  Future<ResultDart<Unit, BookmarkFailure>> saveBookmark(
    BookmarkedPokemon bookmark,
  ) async {
    try {
      final bookmarks = await _readBookmarks();
      final nextBookmarks = [
        ...bookmarks.where((item) => item.id != bookmark.id),
        bookmark,
      ];
      await _localDataSource.saveBookmark(bookmark.toDto());
      _bookmarksController.add(nextBookmarks);
      return Success.unit();
    } on Object catch (error) {
      return Failure(BookmarkFailure('Failed save bookmark', cause: error));
    }
  }

  @override
  Future<ResultDart<Unit, BookmarkFailure>> removeBookmark(int id) async {
    try {
      final bookmarks = await _readBookmarks();
      final nextBookmarks = bookmarks
          .where((bookmark) => bookmark.id != id)
          .toList(growable: false);
      await _localDataSource.removeBookmark(id);
      _bookmarksController.add(nextBookmarks);
      return Success.unit();
    } on Object catch (error) {
      return Failure(BookmarkFailure('Failed remove bookmark', cause: error));
    }
  }

  @override
  Future<ResultDart<bool, BookmarkFailure>> toggleBookmark(
    BookmarkedPokemon bookmark,
  ) async {
    try {
      final bookmarks = await _readBookmarks();
      final isSaved = bookmarks.any((item) => item.id == bookmark.id);
      if (isSaved) {
        final nextBookmarks = bookmarks
            .where((item) => item.id != bookmark.id)
            .toList(growable: false);
        await _localDataSource.removeBookmark(bookmark.id);
        _bookmarksController.add(nextBookmarks);
        return const Success(false);
      }

      final nextBookmarks = [
        ...bookmarks.where((item) => item.id != bookmark.id),
        bookmark,
      ];
      await _localDataSource.saveBookmark(bookmark.toDto());
      _bookmarksController.add(nextBookmarks);
      return const Success(true);
    } on Object catch (error) {
      return Failure(BookmarkFailure('Failed toggle bookmark', cause: error));
    }
  }

  Future<List<BookmarkedPokemon>> _readBookmarks() async {
    final dtos = await _localDataSource.getBookmarks();
    return dtos.map((dto) => dto.toDomain()).toList(growable: false);
  }
}
