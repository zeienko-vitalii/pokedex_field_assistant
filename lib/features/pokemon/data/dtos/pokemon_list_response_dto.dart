import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:pokedex_field_assistant/features/pokemon/data/dtos/pokemon_list_item_dto.dart';

part 'pokemon_list_response_dto.freezed.dart';
part 'pokemon_list_response_dto.g.dart';

@freezed
abstract class PokemonListResponseDto with _$PokemonListResponseDto {
  const factory PokemonListResponseDto({
    required List<PokemonListItemDto> results,
  }) = _PokemonListResponseDto;

  factory PokemonListResponseDto.fromJson(Map<String, dynamic> json) =>
      _$PokemonListResponseDtoFromJson(json);
}
