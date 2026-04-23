import 'package:bloc/bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:pokedex_field_assistant/features/bookmarks/domain/entities/bookmarked_pokemon.dart';
import 'package:pokedex_field_assistant/features/bookmarks/domain/repositories/bookmarks_repository.dart';
import 'package:pokedex_field_assistant/features/bookmarks/presentation/cubit/bookmark_status_state.dart';

@injectable
class BookmarkStatusCubit extends Cubit<BookmarkStatusState> {
  BookmarkStatusCubit(this._repository)
    : super(const BookmarkStatusState.initial());

  final BookmarksRepository _repository;

  Future<void> loadStatus(int id) async {
    emit(const BookmarkStatusState.loading());
    final result = await _repository.isBookmarked(id);
    result.fold(
      (isBookmarked) => emit(
        BookmarkStatusState.success(isBookmarked: isBookmarked),
      ),
      (failure) => emit(BookmarkStatusState.failure(message: failure.message)),
    );
  }

  Future<void> toggleBookmark(BookmarkedPokemon bookmark) async {
    emit(const BookmarkStatusState.loading());
    final result = await _repository.toggleBookmark(bookmark);
    result.fold(
      (isBookmarked) => emit(
        BookmarkStatusState.success(isBookmarked: isBookmarked),
      ),
      (failure) => emit(BookmarkStatusState.failure(message: failure.message)),
    );
  }
}
