import 'package:injectable/injectable.dart';
import 'package:pokedex_field_assistant/features/pokemon/data/api/pokemon_api_client.dart';
import 'package:pokedex_field_assistant/features/pokemon/data/dtos/pokemon_list_item_dto.dart';
import 'package:pokedex_field_assistant/features/pokemon/data/mappers/pokemon_mapper.dart';
import 'package:pokedex_field_assistant/features/pokemon/domain/entities/pokemon_details.dart';
import 'package:pokedex_field_assistant/features/pokemon/domain/entities/pokemon_list_item.dart';
import 'package:pokedex_field_assistant/features/pokemon/domain/failures/pokemon_failure.dart';
import 'package:pokedex_field_assistant/features/pokemon/domain/repositories/pokemon_repository.dart';
import 'package:result_dart/result_dart.dart';

@LazySingleton(as: PokemonRepository)
final class PokemonRepositoryImpl implements PokemonRepository {
  PokemonRepositoryImpl(this._apiClient);

  final PokemonApiClient _apiClient;

  List<PokemonListItemDto>? _cachedIndex;
  int? _cachedLimit;
  int? _cachedOffset;

  @override
  Future<ResultDart<List<PokemonListItem>, PokemonFailure>> searchPokemon(
    String query, {
    int limit = 200,
    int offset = 0,
  }) async {
    try {
      final index = await _getPokemonIndex(limit: limit, offset: offset);
      final normalizedQuery = query.trim().toLowerCase();
      final filteredDtos = normalizedQuery.isEmpty
          ? index
          : index
                .where(
                  (item) => item.name.toLowerCase().contains(normalizedQuery),
                )
                .toList(growable: false);

      return Success(
        filteredDtos.map((item) => item.toDomain()).toList(growable: false),
      );
    } on Object catch (error) {
      return Failure(PokemonFailure('Failed search', cause: error));
    }
  }

  @override
  Future<ResultDart<PokemonDetails, PokemonFailure>> getPokemonDetails(
    String nameOrId,
  ) async {
    try {
      final dto = await _apiClient.fetchPokemonDetails(nameOrId);
      return Success(dto.toDomain());
    } on Object catch (error) {
      return Failure(PokemonFailure('Failed details', cause: error));
    }
  }

  Future<List<PokemonListItemDto>> _getPokemonIndex({
    required int limit,
    required int offset,
  }) async {
    final cachedIndex = _cachedIndex;
    if (cachedIndex != null &&
        _cachedLimit == limit &&
        _cachedOffset == offset) {
      return cachedIndex;
    }

    final response = await _apiClient.fetchPokemonList(
      limit: limit,
      offset: offset,
    );
    _cachedIndex = response.results;
    _cachedLimit = limit;
    _cachedOffset = offset;

    return response.results;
  }
}
