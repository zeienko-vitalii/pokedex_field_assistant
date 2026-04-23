import 'package:pokedex_field_assistant/features/pokemon/domain/entities/pokemon_details.dart';
import 'package:pokedex_field_assistant/features/pokemon/domain/entities/pokemon_list_item.dart';
import 'package:pokedex_field_assistant/features/pokemon/domain/failures/pokemon_failure.dart';
import 'package:result_dart/result_dart.dart';

abstract interface class PokemonRepository {
  Future<ResultDart<List<PokemonListItem>, PokemonFailure>> searchPokemon(
    String query, {
    int limit = 100,
    int offset = 0,
  });

  Future<ResultDart<List<PokemonListItem>, PokemonFailure>> searchPokemonByType(
    String type, {
    int limit = 200,
    int offset = 0,
  });

  Future<ResultDart<PokemonDetails, PokemonFailure>> getPokemonDetails(
    String nameOrId,
  );
}
