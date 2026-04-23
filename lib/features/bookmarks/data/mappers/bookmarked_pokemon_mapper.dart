import 'package:pokedex_field_assistant/features/bookmarks/data/dtos/bookmarked_pokemon_dto.dart';
import 'package:pokedex_field_assistant/features/bookmarks/domain/entities/bookmarked_pokemon.dart';
import 'package:pokedex_field_assistant/features/pokemon/domain/entities/pokemon_details.dart';
import 'package:pokedex_field_assistant/features/pokemon/domain/entities/pokemon_list_item.dart';

extension BookmarkedPokemonDtoMapper on BookmarkedPokemonDto {
  BookmarkedPokemon toDomain() {
    return BookmarkedPokemon(
      id: id,
      name: name,
      spriteUrl: spriteUrl,
      primaryType: primaryType,
      bookmarkedAt: bookmarkedAt,
    );
  }
}

extension BookmarkedPokemonMapper on BookmarkedPokemon {
  BookmarkedPokemonDto toDto() {
    return BookmarkedPokemonDto(
      id: id,
      name: name,
      spriteUrl: spriteUrl,
      primaryType: primaryType,
      bookmarkedAt: bookmarkedAt,
    );
  }
}

extension PokemonListItemBookmarkMapper on PokemonListItem {
  BookmarkedPokemon toBookmark({DateTime? bookmarkedAt}) {
    return BookmarkedPokemon(
      id: id,
      name: name,
      spriteUrl: spriteUrl,
      primaryType: primaryType,
      bookmarkedAt: bookmarkedAt ?? DateTime.now(),
    );
  }
}

extension PokemonDetailsBookmarkMapper on PokemonDetails {
  BookmarkedPokemon toBookmark({DateTime? bookmarkedAt}) {
    return BookmarkedPokemon(
      id: id,
      name: name,
      spriteUrl: spriteUrl,
      primaryType: types.isEmpty ? 'unknown' : types.first,
      bookmarkedAt: bookmarkedAt ?? DateTime.now(),
    );
  }
}
