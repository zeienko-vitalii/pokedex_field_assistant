import 'package:freezed_annotation/freezed_annotation.dart';

part 'pokemon_sprites_dto.freezed.dart';
part 'pokemon_sprites_dto.g.dart';

@freezed
abstract class PokemonSpritesDto with _$PokemonSpritesDto {
  const factory PokemonSpritesDto({
    @JsonKey(name: 'front_default') String? frontDefault,
  }) = _PokemonSpritesDto;

  factory PokemonSpritesDto.fromJson(Map<String, dynamic> json) =>
      _$PokemonSpritesDtoFromJson(json);
}
