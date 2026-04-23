import 'package:freezed_annotation/freezed_annotation.dart';

part 'bookmarked_pokemon.freezed.dart';

@freezed
abstract class BookmarkedPokemon with _$BookmarkedPokemon {
  const factory BookmarkedPokemon({
    required int id,
    required String name,
    required String? spriteUrl,
    required String primaryType,
    required DateTime bookmarkedAt,
  }) = _BookmarkedPokemon;
}
