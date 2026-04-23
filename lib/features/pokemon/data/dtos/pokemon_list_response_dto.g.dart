// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pokemon_list_response_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PokemonListResponseDto _$PokemonListResponseDtoFromJson(
  Map<String, dynamic> json,
) => _PokemonListResponseDto(
  results: (json['results'] as List<dynamic>)
      .map((e) => PokemonListItemDto.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$PokemonListResponseDtoToJson(
  _PokemonListResponseDto instance,
) => <String, dynamic>{'results': instance.results};
