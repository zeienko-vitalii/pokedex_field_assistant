import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:pokedex_field_assistant/features/bookmarks/domain/entities/bookmarked_pokemon.dart';

part 'bookmarks_state.freezed.dart';

@freezed
abstract class BookmarksState with _$BookmarksState {
  const factory BookmarksState.initial() = _Initial;
  const factory BookmarksState.loading() = _Loading;
  const factory BookmarksState.empty() = _Empty;
  const factory BookmarksState.success({
    required List<BookmarkedPokemon> bookmarks,
  }) = _Success;
  const factory BookmarksState.failure({required String message}) = _Failure;
}
