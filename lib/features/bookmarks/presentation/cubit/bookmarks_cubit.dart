import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:pokedex_field_assistant/features/bookmarks/domain/entities/bookmarked_pokemon.dart';
import 'package:pokedex_field_assistant/features/bookmarks/domain/repositories/bookmarks_repository.dart';
import 'package:pokedex_field_assistant/features/bookmarks/presentation/cubit/bookmarks_state.dart';

@injectable
class BookmarksCubit extends Cubit<BookmarksState> {
  BookmarksCubit(this._repository) : super(const BookmarksState.initial());

  final BookmarksRepository _repository;
  StreamSubscription<List<BookmarkedPokemon>>? _subscription;

  Future<void> loadBookmarks() async {
    emit(const BookmarksState.loading());
    await _subscription?.cancel();
    _subscription = _repository.watchBookmarks().listen(_emitBookmarks);

    final result = await _repository.getBookmarks();
    result.fold(
      _emitBookmarks,
      (failure) => emit(BookmarksState.failure(message: failure.message)),
    );
  }

  Future<void> toggleBookmark(BookmarkedPokemon bookmark) async {
    final result = await _repository.toggleBookmark(bookmark);
    result.fold(
      (_) {},
      (failure) => emit(BookmarksState.failure(message: failure.message)),
    );
  }

  bool isBookmarked(int id) {
    return state.maybeWhen(
      success: (bookmarks) => bookmarks.any((bookmark) => bookmark.id == id),
      orElse: () => false,
    );
  }

  void _emitBookmarks(List<BookmarkedPokemon> bookmarks) {
    if (bookmarks.isEmpty) {
      emit(const BookmarksState.empty());
      return;
    }

    emit(BookmarksState.success(bookmarks: bookmarks));
  }

  @override
  Future<void> close() async {
    await _subscription?.cancel();
    return super.close();
  }
}
