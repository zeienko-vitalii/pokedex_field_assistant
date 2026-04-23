// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pokemon_ability_slot_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PokemonAbilitySlotDto _$PokemonAbilitySlotDtoFromJson(
  Map<String, dynamic> json,
) => _PokemonAbilitySlotDto(
  ability: PokemonNamedResourceDto.fromJson(
    json['ability'] as Map<String, dynamic>,
  ),
  slot: (json['slot'] as num).toInt(),
);

Map<String, dynamic> _$PokemonAbilitySlotDtoToJson(
  _PokemonAbilitySlotDto instance,
) => <String, dynamic>{'ability': instance.ability, 'slot': instance.slot};
