import 'package:freezed_annotation/freezed_annotation.dart';

part 'pokemon_named_resource_dto.freezed.dart';
part 'pokemon_named_resource_dto.g.dart';

@freezed
abstract class PokemonNamedResourceDto with _$PokemonNamedResourceDto {
  const factory PokemonNamedResourceDto({
    required String name,
    required String url,
  }) = _PokemonNamedResourceDto;

  factory PokemonNamedResourceDto.fromJson(Map<String, dynamic> json) =>
      _$PokemonNamedResourceDtoFromJson(json);
}
