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

  static const int _detailsConcurrencyLimit = 8;

  final PokemonApiClient _apiClient;

  List<PokemonListItemDto>? _cachedIndex;
  int? _cachedLimit;
  int? _cachedOffset;
  final Map<String, PokemonDetails> _cachedDetails = {};

  @override
  Future<ResultDart<List<PokemonListItem>, PokemonFailure>> searchPokemon(
    String query, {
    int limit = 100,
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
      final visibleDtos = normalizedQuery.isEmpty
          ? filteredDtos.take(100).toList(growable: false)
          : filteredDtos;
      final items =
          await _mapWithConcurrency<PokemonListItemDto, PokemonListItem>(
            visibleDtos,
            _detailsConcurrencyLimit,
            _getPokemonListItem,
          );

      return Success(items);
    } on Object catch (error) {
      return Failure(PokemonFailure('Failed search', cause: error));
    }
  }

  @override
  Future<ResultDart<List<PokemonListItem>, PokemonFailure>> searchPokemonByType(
    String type, {
    int limit = 200,
    int offset = 0,
  }) async {
    try {
      final index = await _getPokemonIndex(limit: limit, offset: offset);
      final normalizedType = type.trim().toLowerCase();
      final matches =
          await _mapWithConcurrency<PokemonListItemDto, PokemonListItem?>(
            index,
            _detailsConcurrencyLimit,
            (item) => _getPokemonListItemIfType(item, normalizedType),
          );
      final items = matches.whereType<PokemonListItem>().toList(
        growable: false,
      );

      return Success(items);
    } on Object catch (error) {
      return Failure(PokemonFailure('Failed search by type', cause: error));
    }
  }

  @override
  Future<ResultDart<PokemonDetails, PokemonFailure>> getPokemonDetails(
    String nameOrId,
  ) async {
    try {
      final details = await _getPokemonDetails(nameOrId);
      return Success(details);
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

  Future<PokemonListItem> _getPokemonListItem(PokemonListItemDto item) async {
    final details = await _getPokemonDetails(item.name);
    return item.toDomain(details);
  }

  Future<PokemonListItem?> _getPokemonListItemIfType(
    PokemonListItemDto item,
    String type,
  ) async {
    final details = await _getPokemonDetails(item.name);
    if (!details.types.contains(type)) {
      return null;
    }

    return item.toDomain(details);
  }

  Future<PokemonDetails> _getPokemonDetails(String nameOrId) async {
    final cacheKey = nameOrId.toLowerCase();
    final cachedDetails = _cachedDetails[cacheKey];
    if (cachedDetails != null) {
      return cachedDetails;
    }

    final details = (await _apiClient.fetchPokemonDetails(nameOrId)).toDomain();
    _cachedDetails[details.name.toLowerCase()] = details;
    _cachedDetails[details.id.toString()] = details;
    _cachedDetails[cacheKey] = details;

    return details;
  }

  Future<List<R>> _mapWithConcurrency<T, R>(
    List<T> items,
    int concurrencyLimit,
    Future<R> Function(T item) mapper,
  ) async {
    final results = <R>[];

    for (var index = 0; index < items.length; index += concurrencyLimit) {
      final end = (index + concurrencyLimit).clamp(0, items.length);
      final chunk = items.sublist(index, end);
      results.addAll(await Future.wait(chunk.map(mapper)));
    }

    return results;
  }
}
