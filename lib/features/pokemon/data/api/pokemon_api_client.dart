import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:pokedex_field_assistant/core/network/api_constants.dart';
import 'package:pokedex_field_assistant/features/pokemon/data/dtos/pokemon_details_dto.dart';
import 'package:pokedex_field_assistant/features/pokemon/data/dtos/pokemon_list_response_dto.dart';

abstract interface class PokemonApiClient {
  Future<PokemonListResponseDto> fetchPokemonList({
    required int limit,
    required int offset,
  });

  Future<PokemonDetailsDto> fetchPokemonDetails(String nameOrId);
}

@LazySingleton(as: PokemonApiClient)
final class PokemonApiClientImpl implements PokemonApiClient {
  PokemonApiClientImpl(@Named(ApiConstants.pokeApiName) this._dio);

  final Dio _dio;

  @override
  Future<PokemonListResponseDto> fetchPokemonList({
    required int limit,
    required int offset,
  }) async {
    final response = await _dio.get<Map<String, dynamic>>(
      '/pokemon',
      queryParameters: {'limit': limit, 'offset': offset},
    );

    final data = response.data;
    if (data == null) {
      throw const FormatException('PokemonApi returned an empty Pokemon list.');
    }

    return PokemonListResponseDto.fromJson(data);
  }

  @override
  Future<PokemonDetailsDto> fetchPokemonDetails(String nameOrId) async {
    final response = await _dio.get<Map<String, dynamic>>(
      '/pokemon/$nameOrId',
    );

    final data = response.data;
    if (data == null) {
      throw FormatException('PokemonApi returned empty details for $nameOrId.');
    }

    return PokemonDetailsDto.fromJson(data);
  }
}
