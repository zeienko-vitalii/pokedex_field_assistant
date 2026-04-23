import 'package:pokedex_field_assistant/features/pokemon/data/dtos/pokemon_details_dto.dart';
import 'package:pokedex_field_assistant/features/pokemon/data/dtos/pokemon_list_item_dto.dart';
import 'package:pokedex_field_assistant/features/pokemon/data/dtos/pokemon_stat_dto.dart';
import 'package:pokedex_field_assistant/features/pokemon/domain/entities/pokemon_details.dart';
import 'package:pokedex_field_assistant/features/pokemon/domain/entities/pokemon_list_item.dart';
import 'package:pokedex_field_assistant/features/pokemon/domain/entities/pokemon_stat.dart';

extension PokemonListItemDtoMapper on PokemonListItemDto {
  PokemonListItem toDomain(PokemonDetails details) {
    return PokemonListItem(
      id: details.id,
      name: details.name,
      url: url,
      spriteUrl: details.spriteUrl,
      primaryType: details.types.isEmpty ? 'unknown' : details.types.first,
    );
  }
}

extension PokemonDetailsDtoMapper on PokemonDetailsDto {
  PokemonDetails toDomain() {
    return PokemonDetails(
      id: id,
      name: name,
      height: height,
      weight: weight,
      spriteUrl: sprites.frontDefault,
      types: types.map((slot) => slot.type.name).toList(growable: false),
      abilities: abilities
          .map((slot) => slot.ability.name)
          .toList(growable: false),
      stats: stats.map((stat) => stat.toDomain()).toList(growable: false),
    );
  }
}

extension PokemonStatDtoMapper on PokemonStatDto {
  PokemonStat toDomain() {
    return PokemonStat(
      name: stat.name,
      baseValue: baseValue,
    );
  }
}
