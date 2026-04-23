import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:pokedex_field_assistant/features/pokemon/data/dtos/pokemon_named_resource_dto.dart';

part 'pokemon_type_slot_dto.freezed.dart';
part 'pokemon_type_slot_dto.g.dart';

@freezed
abstract class PokemonTypeSlotDto with _$PokemonTypeSlotDto {
  const factory PokemonTypeSlotDto({
    required int slot,
    required PokemonNamedResourceDto type,
  }) = _PokemonTypeSlotDto;

  factory PokemonTypeSlotDto.fromJson(Map<String, dynamic> json) =>
      _$PokemonTypeSlotDtoFromJson(json);
}
