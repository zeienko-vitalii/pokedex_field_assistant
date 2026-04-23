// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pokemon_type_slot_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PokemonTypeSlotDto _$PokemonTypeSlotDtoFromJson(Map<String, dynamic> json) =>
    _PokemonTypeSlotDto(
      slot: (json['slot'] as num).toInt(),
      type: PokemonNamedResourceDto.fromJson(
        json['type'] as Map<String, dynamic>,
      ),
    );

Map<String, dynamic> _$PokemonTypeSlotDtoToJson(_PokemonTypeSlotDto instance) =>
    <String, dynamic>{'slot': instance.slot, 'type': instance.type};
