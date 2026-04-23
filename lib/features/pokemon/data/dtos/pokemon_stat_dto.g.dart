// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pokemon_stat_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PokemonStatDto _$PokemonStatDtoFromJson(Map<String, dynamic> json) =>
    _PokemonStatDto(
      baseValue: (json['base_stat'] as num).toInt(),
      stat: PokemonNamedResourceDto.fromJson(
        json['stat'] as Map<String, dynamic>,
      ),
    );

Map<String, dynamic> _$PokemonStatDtoToJson(_PokemonStatDto instance) =>
    <String, dynamic>{'base_stat': instance.baseValue, 'stat': instance.stat};
