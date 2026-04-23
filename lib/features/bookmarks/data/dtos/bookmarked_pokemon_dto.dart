import 'package:freezed_annotation/freezed_annotation.dart';

part 'bookmarked_pokemon_dto.freezed.dart';
part 'bookmarked_pokemon_dto.g.dart';

@freezed
abstract class BookmarkedPokemonDto with _$BookmarkedPokemonDto {
  const factory BookmarkedPokemonDto({
    required int id,
    required String name,
    required String? spriteUrl,
    required String primaryType,
    required DateTime bookmarkedAt,
  }) = _BookmarkedPokemonDto;

  factory BookmarkedPokemonDto.fromJson(Map<String, dynamic> json) =>
      _$BookmarkedPokemonDtoFromJson(json);
}
