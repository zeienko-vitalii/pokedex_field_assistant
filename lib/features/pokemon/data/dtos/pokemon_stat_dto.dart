import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:pokedex_field_assistant/features/pokemon/data/dtos/pokemon_named_resource_dto.dart';

part 'pokemon_stat_dto.freezed.dart';
part 'pokemon_stat_dto.g.dart';

@freezed
abstract class PokemonStatDto with _$PokemonStatDto {
  const factory PokemonStatDto({
    @JsonKey(name: 'base_stat') required int baseValue,
    required PokemonNamedResourceDto stat,
  }) = _PokemonStatDto;

  factory PokemonStatDto.fromJson(Map<String, dynamic> json) =>
      _$PokemonStatDtoFromJson(json);
}
