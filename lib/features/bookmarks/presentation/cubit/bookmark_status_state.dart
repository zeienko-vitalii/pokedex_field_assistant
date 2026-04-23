import 'package:freezed_annotation/freezed_annotation.dart';

part 'bookmark_status_state.freezed.dart';

@freezed
abstract class BookmarkStatusState with _$BookmarkStatusState {
  const factory BookmarkStatusState.initial() = _Initial;
  const factory BookmarkStatusState.loading() = _Loading;
  const factory BookmarkStatusState.success({
    required bool isBookmarked,
  }) = _Success;
  const factory BookmarkStatusState.failure({
    required String message,
  }) = _Failure;
}
