// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'bookmarked_pokemon_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_BookmarkedPokemonDto _$BookmarkedPokemonDtoFromJson(
  Map<String, dynamic> json,
) => _BookmarkedPokemonDto(
  id: (json['id'] as num).toInt(),
  name: json['name'] as String,
  spriteUrl: json['spriteUrl'] as String?,
  primaryType: json['primaryType'] as String,
  bookmarkedAt: DateTime.parse(json['bookmarkedAt'] as String),
);

Map<String, dynamic> _$BookmarkedPokemonDtoToJson(
  _BookmarkedPokemonDto instance,
) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'spriteUrl': instance.spriteUrl,
  'primaryType': instance.primaryType,
  'bookmarkedAt': instance.bookmarkedAt.toIso8601String(),
};
