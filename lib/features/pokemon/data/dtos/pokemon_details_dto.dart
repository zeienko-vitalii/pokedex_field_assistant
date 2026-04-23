import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:pokedex_field_assistant/features/pokemon/data/dtos/pokemon_ability_slot_dto.dart';
import 'package:pokedex_field_assistant/features/pokemon/data/dtos/pokemon_sprites_dto.dart';
import 'package:pokedex_field_assistant/features/pokemon/data/dtos/pokemon_stat_dto.dart';
import 'package:pokedex_field_assistant/features/pokemon/data/dtos/pokemon_type_slot_dto.dart';

part 'pokemon_details_dto.freezed.dart';
part 'pokemon_details_dto.g.dart';

@freezed
abstract class PokemonDetailsDto with _$PokemonDetailsDto {
  const factory PokemonDetailsDto({
    required int id,
    required String name,
    required int height,
    required int weight,
    required PokemonSpritesDto sprites,
    required List<PokemonTypeSlotDto> types,
    required List<PokemonAbilitySlotDto> abilities,
    required List<PokemonStatDto> stats,
  }) = _PokemonDetailsDto;

  factory PokemonDetailsDto.fromJson(Map<String, dynamic> json) =>
      _$PokemonDetailsDtoFromJson(json);
}
