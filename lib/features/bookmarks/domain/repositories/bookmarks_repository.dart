import 'package:pokedex_field_assistant/features/bookmarks/domain/entities/bookmarked_pokemon.dart';
import 'package:pokedex_field_assistant/features/bookmarks/domain/failures/bookmark_failure.dart';
import 'package:result_dart/result_dart.dart';

abstract interface class BookmarksRepository {
  Stream<List<BookmarkedPokemon>> watchBookmarks();

  Future<ResultDart<List<BookmarkedPokemon>, BookmarkFailure>> getBookmarks();

  Future<ResultDart<bool, BookmarkFailure>> isBookmarked(int id);

  Future<ResultDart<Unit, BookmarkFailure>> saveBookmark(
    BookmarkedPokemon bookmark,
  );

  Future<ResultDart<Unit, BookmarkFailure>> removeBookmark(int id);

  Future<ResultDart<bool, BookmarkFailure>> toggleBookmark(
    BookmarkedPokemon bookmark,
  );
}
