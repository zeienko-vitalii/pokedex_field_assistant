import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:pokedex_field_assistant/features/pokemon/data/dtos/pokemon_named_resource_dto.dart';

part 'pokemon_ability_slot_dto.freezed.dart';
part 'pokemon_ability_slot_dto.g.dart';

@freezed
abstract class PokemonAbilitySlotDto with _$PokemonAbilitySlotDto {
  const factory PokemonAbilitySlotDto({
    required PokemonNamedResourceDto ability,
    required int slot,
  }) = _PokemonAbilitySlotDto;

  factory PokemonAbilitySlotDto.fromJson(Map<String, dynamic> json) =>
      _$PokemonAbilitySlotDtoFromJson(json);
}
