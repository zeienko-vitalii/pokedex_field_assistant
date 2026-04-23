import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:pokedex_field_assistant/features/pokemon/data/api/pokemon_api_client.dart';

class _MockDio extends Mock implements Dio {}

void main() {
  late Dio dio;
  late PokemonApiClient client;

  setUp(() {
    dio = _MockDio();
    client = PokemonApiClientImpl(dio);
  });

  group('PokemonApiClientImpl', () {
    test(
      'fetchPokemonList requests pokemon endpoint and parses results',
      () async {
        when(
          () => dio.get<Map<String, dynamic>>(
            '/pokemon',
            queryParameters: any(named: 'queryParameters'),
          ),
        ).thenAnswer(
          (_) async => Response<Map<String, dynamic>>(
            requestOptions: RequestOptions(path: '/pokemon'),
            data: {
              'results': [
                {
                  'name': 'bulbasaur',
                  'url': 'https://pokeapi.co/api/v2/pokemon/1/',
                },
              ],
            },
          ),
        );

        final response = await client.fetchPokemonList(limit: 2, offset: 4);

        expect(response.results, hasLength(1));
        expect(response.results.single.name, equals('bulbasaur'));
        expect(response.results.single.url, contains('/pokemon/1/'));

        final capturedQuery = verify(
          () => dio.get<Map<String, dynamic>>(
            '/pokemon',
            queryParameters: captureAny(named: 'queryParameters'),
          ),
        ).captured.single;
        expect(capturedQuery, equals({'limit': 2, 'offset': 4}));
      },
    );

    test(
      'fetchPokemonDetails requests details endpoint and parses data',
      () async {
        when(
          () => dio.get<Map<String, dynamic>>('/pokemon/pikachu'),
        ).thenAnswer(
          (_) async => Response<Map<String, dynamic>>(
            requestOptions: RequestOptions(path: '/pokemon/pikachu'),
            data: {
              'id': 25,
              'name': 'pikachu',
              'height': 4,
              'weight': 60,
              'sprites': {'front_default': 'https://img.test/pikachu.png'},
              'types': [
                {
                  'slot': 1,
                  'type': {
                    'name': 'electric',
                    'url': 'https://pokeapi.co/api/v2/type/13/',
                  },
                },
              ],
              'abilities': [
                {
                  'slot': 1,
                  'ability': {
                    'name': 'static',
                    'url': 'https://pokeapi.co/api/v2/ability/9/',
                  },
                },
              ],
              'stats': [
                {
                  'base_stat': 35,
                  'stat': {
                    'name': 'hp',
                    'url': 'https://pokeapi.co/api/v2/stat/1/',
                  },
                },
              ],
            },
          ),
        );

        final details = await client.fetchPokemonDetails('pikachu');

        expect(details.id, equals(25));
        expect(details.name, equals('pikachu'));
        expect(
          details.sprites.frontDefault,
          equals('https://img.test/pikachu.png'),
        );
        expect(details.types.single.type.name, equals('electric'));
        expect(details.abilities.single.ability.name, equals('static'));
        expect(details.stats.single.stat.name, equals('hp'));
        expect(details.stats.single.baseValue, equals(35));
      },
    );
  });
}
