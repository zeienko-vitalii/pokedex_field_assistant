import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:pokedex_field_assistant/features/pokemon/data/api/pokemon_api_client.dart';
import 'package:pokedex_field_assistant/features/pokemon/data/dtos/pokemon_ability_slot_dto.dart';
import 'package:pokedex_field_assistant/features/pokemon/data/dtos/pokemon_details_dto.dart';
import 'package:pokedex_field_assistant/features/pokemon/data/dtos/pokemon_list_item_dto.dart';
import 'package:pokedex_field_assistant/features/pokemon/data/dtos/pokemon_list_response_dto.dart';
import 'package:pokedex_field_assistant/features/pokemon/data/dtos/pokemon_named_resource_dto.dart';
import 'package:pokedex_field_assistant/features/pokemon/data/dtos/pokemon_sprites_dto.dart';
import 'package:pokedex_field_assistant/features/pokemon/data/dtos/pokemon_stat_dto.dart';
import 'package:pokedex_field_assistant/features/pokemon/data/dtos/pokemon_type_slot_dto.dart';
import 'package:pokedex_field_assistant/features/pokemon/data/repositories/pokemon_repository_impl.dart';
import 'package:pokedex_field_assistant/features/pokemon/domain/failures/pokemon_failure.dart';
import 'package:pokedex_field_assistant/features/pokemon/domain/repositories/pokemon_repository.dart';

class _MockPokemonApiClient extends Mock implements PokemonApiClient {}

void main() {
  late PokemonApiClient apiClient;
  late PokemonRepository repository;

  setUp(() {
    apiClient = _MockPokemonApiClient();
    repository = PokemonRepositoryImpl(apiClient);
  });

  group('PokemonRepositoryImpl', () {
    test('searchPokemon filters fetched index case-insensitively', () async {
      when(
        () => apiClient.fetchPokemonList(limit: 100, offset: 0),
      ).thenAnswer(
        (_) async => const PokemonListResponseDto(
          results: [
            PokemonListItemDto(
              name: 'bulbasaur',
              url: 'https://pokeapi.co/api/v2/pokemon/1/',
            ),
            PokemonListItemDto(
              name: 'Charmander',
              url: 'https://pokeapi.co/api/v2/pokemon/4/',
            ),
            PokemonListItemDto(
              name: 'charizard',
              url: 'https://pokeapi.co/api/v2/pokemon/6/',
            ),
          ],
        ),
      );
      when(() => apiClient.fetchPokemonDetails('Charmander')).thenAnswer(
        (_) async => _pokemonDetailsDto(
          id: 4,
          name: 'charmander',
          spriteUrl: 'https://img.test/charmander.png',
          primaryType: 'fire',
        ),
      );
      when(() => apiClient.fetchPokemonDetails('charizard')).thenAnswer(
        (_) async => _pokemonDetailsDto(
          id: 6,
          name: 'charizard',
          spriteUrl: 'https://img.test/charizard.png',
          primaryType: 'fire',
        ),
      );

      final result = await repository.searchPokemon('CHAR');

      final items = result.getOrThrow();
      expect(
        items.map((item) => item.name),
        equals(['charmander', 'charizard']),
      );
      expect(items.map((item) => item.primaryType), equals(['fire', 'fire']));
    });

    test('empty search query returns fetched index', () async {
      when(
        () => apiClient.fetchPokemonList(limit: 100, offset: 0),
      ).thenAnswer(
        (_) async => const PokemonListResponseDto(
          results: [
            PokemonListItemDto(
              name: 'bulbasaur',
              url: 'https://pokeapi.co/api/v2/pokemon/1/',
            ),
          ],
        ),
      );
      when(() => apiClient.fetchPokemonDetails('bulbasaur')).thenAnswer(
        (_) async => _pokemonDetailsDto(
          id: 1,
          name: 'bulbasaur',
          spriteUrl: 'https://img.test/bulbasaur.png',
          primaryType: 'grass',
        ),
      );

      final result = await repository.searchPokemon('');

      expect(result.getOrThrow().single.name, equals('bulbasaur'));
      expect(result.getOrThrow().single.spriteUrl, isNotNull);
    });

    test('searchPokemon maps api errors to PokemonFailure', () async {
      when(
        () => apiClient.fetchPokemonList(limit: 100, offset: 0),
      ).thenThrow(
        DioException(
          requestOptions: RequestOptions(path: '/pokemon'),
          type: DioExceptionType.connectionTimeout,
        ),
      );

      final result = await repository.searchPokemon('char');

      final failure = result.exceptionOrNull();
      expect(failure, isA<PokemonFailure>());
      expect(failure?.message, equals('Failed search'));
    });

    test('searchPokemonByType filters fetched details by type', () async {
      when(
        () => apiClient.fetchPokemonList(limit: 200, offset: 0),
      ).thenAnswer(
        (_) async => const PokemonListResponseDto(
          results: [
            PokemonListItemDto(
              name: 'bulbasaur',
              url: 'https://pokeapi.co/api/v2/pokemon/1/',
            ),
            PokemonListItemDto(
              name: 'charmander',
              url: 'https://pokeapi.co/api/v2/pokemon/4/',
            ),
          ],
        ),
      );
      when(() => apiClient.fetchPokemonDetails('bulbasaur')).thenAnswer(
        (_) async => _pokemonDetailsDto(
          id: 1,
          name: 'bulbasaur',
          spriteUrl: 'https://img.test/bulbasaur.png',
          primaryType: 'grass',
        ),
      );
      when(() => apiClient.fetchPokemonDetails('charmander')).thenAnswer(
        (_) async => _pokemonDetailsDto(
          id: 4,
          name: 'charmander',
          spriteUrl: 'https://img.test/charmander.png',
          primaryType: 'fire',
        ),
      );

      final result = await repository.searchPokemonByType('fire');

      final items = result.getOrThrow();
      expect(items, hasLength(1));
      expect(items.single.name, equals('charmander'));
      expect(items.single.primaryType, equals('fire'));
    });

    test('searchPokemonByType reuses cached details', () async {
      when(
        () => apiClient.fetchPokemonList(limit: 100, offset: 0),
      ).thenAnswer(
        (_) async => const PokemonListResponseDto(
          results: [
            PokemonListItemDto(
              name: 'charmander',
              url: 'https://pokeapi.co/api/v2/pokemon/4/',
            ),
          ],
        ),
      );
      when(
        () => apiClient.fetchPokemonList(limit: 200, offset: 0),
      ).thenAnswer(
        (_) async => const PokemonListResponseDto(
          results: [
            PokemonListItemDto(
              name: 'charmander',
              url: 'https://pokeapi.co/api/v2/pokemon/4/',
            ),
          ],
        ),
      );
      when(() => apiClient.fetchPokemonDetails('charmander')).thenAnswer(
        (_) async => _pokemonDetailsDto(
          id: 4,
          name: 'charmander',
          spriteUrl: 'https://img.test/charmander.png',
          primaryType: 'fire',
        ),
      );

      await repository.searchPokemon('char');
      final result = await repository.searchPokemonByType('fire');

      expect(result.getOrThrow().single.name, equals('charmander'));
      verify(() => apiClient.fetchPokemonDetails('charmander')).called(1);
    });

    test('searchPokemonByType maps api errors to PokemonFailure', () async {
      when(
        () => apiClient.fetchPokemonList(limit: 200, offset: 0),
      ).thenThrow(
        DioException(
          requestOptions: RequestOptions(path: '/pokemon'),
          type: DioExceptionType.connectionTimeout,
        ),
      );

      final result = await repository.searchPokemonByType('fire');

      final failure = result.exceptionOrNull();
      expect(failure, isA<PokemonFailure>());
      expect(failure?.message, equals('Failed search by type'));
    });

    test('getPokemonDetails maps dto to domain entity', () async {
      when(
        () => apiClient.fetchPokemonDetails('pikachu'),
      ).thenAnswer(
        (_) async => const PokemonDetailsDto(
          id: 25,
          name: 'pikachu',
          height: 4,
          weight: 60,
          sprites: PokemonSpritesDto(
            frontDefault: 'https://img.test/pikachu.png',
          ),
          types: [
            PokemonTypeSlotDto(
              slot: 1,
              type: PokemonNamedResourceDto(
                name: 'electric',
                url: 'https://pokeapi.co/api/v2/type/13/',
              ),
            ),
          ],
          abilities: [
            PokemonAbilitySlotDto(
              ability: PokemonNamedResourceDto(
                name: 'static',
                url: 'https://pokeapi.co/api/v2/ability/9/',
              ),
              slot: 1,
            ),
          ],
          stats: [
            PokemonStatDto(
              baseValue: 35,
              stat: PokemonNamedResourceDto(
                name: 'hp',
                url: 'https://pokeapi.co/api/v2/stat/1/',
              ),
            ),
          ],
        ),
      );

      final result = await repository.getPokemonDetails('pikachu');

      final details = result.getOrThrow();
      expect(details.id, equals(25));
      expect(details.name, equals('pikachu'));
      expect(details.types, equals(['electric']));
      expect(details.stats.single.baseValue, equals(35));
    });
  });
}

PokemonDetailsDto _pokemonDetailsDto({
  required int id,
  required String name,
  required String spriteUrl,
  required String primaryType,
}) {
  return PokemonDetailsDto(
    id: id,
    name: name,
    height: 4,
    weight: 60,
    sprites: PokemonSpritesDto(frontDefault: spriteUrl),
    types: [
      PokemonTypeSlotDto(
        slot: 1,
        type: PokemonNamedResourceDto(
          name: primaryType,
          url: 'https://pokeapi.co/api/v2/type/$primaryType/',
        ),
      ),
    ],
    abilities: const [
      PokemonAbilitySlotDto(
        ability: PokemonNamedResourceDto(
          name: 'static',
          url: 'https://pokeapi.co/api/v2/ability/9/',
        ),
        slot: 1,
      ),
    ],
    stats: const [
      PokemonStatDto(
        baseValue: 35,
        stat: PokemonNamedResourceDto(
          name: 'hp',
          url: 'https://pokeapi.co/api/v2/stat/1/',
        ),
      ),
    ],
  );
}
