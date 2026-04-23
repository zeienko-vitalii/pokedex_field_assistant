import 'package:bloc/bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:pokedex_field_assistant/features/pokemon/domain/repositories/pokemon_repository.dart';
import 'package:pokedex_field_assistant/features/pokemon/presentation/cubit/pokemon_search_cubit_state.dart';
import 'package:pokedex_field_assistant/features/weather_recommendations/domain/entities/weather_location.dart';
import 'package:pokedex_field_assistant/features/weather_recommendations/domain/repositories/weather_recommendations_repository.dart';

@injectable
class PokemonSearchCubit extends Cubit<PokemonSearchCubitState> {
  PokemonSearchCubit(
    this._pokemonRepository,
    this._weatherRecommendationsRepository,
  ) : super(const PokemonSearchCubitState.initial());

  final PokemonRepository _pokemonRepository;
  final WeatherRecommendationsRepository _weatherRecommendationsRepository;

  Future<void> loadInitialPokemon() async {
    emit(const PokemonSearchCubitState.loading());
    final results = await _pokemonRepository.searchPokemon('');

    results.fold(
      (results) {
        if (results.isEmpty) {
          emit(const PokemonSearchCubitState.empty());
          return;
        }
        emit(PokemonSearchCubitState.success(query: '', results: results));
      },
      (failure) => emit(
        PokemonSearchCubitState.failure(message: failure.message),
      ),
    );
  }

  Future<void> searchPokemon(String query) async {
    emit(const PokemonSearchCubitState.loading());
    final results = await _pokemonRepository.searchPokemon(query);

    results.fold(
      (results) {
        if (results.isEmpty) {
          emit(const PokemonSearchCubitState.empty());
          return;
        }
        emit(PokemonSearchCubitState.success(query: query, results: results));
      },
      (failure) => emit(
        PokemonSearchCubitState.failure(message: failure.message),
      ),
    );
  }

  Future<void> recommendByWeather(WeatherLocation location) async {
    emit(const PokemonSearchCubitState.loading());
    final recommendationResult = await _weatherRecommendationsRepository
        .recommendForLocation(location);

    await recommendationResult.fold(
      (recommendation) async {
        final results = await _pokemonRepository.searchPokemonByType(
          recommendation.pokemonType,
        );
        results.fold(
          (results) {
            if (results.isEmpty) {
              emit(const PokemonSearchCubitState.empty());
              return;
            }
            emit(
              PokemonSearchCubitState.success(
                query: recommendation.pokemonType,
                results: results,
                recommendation: recommendation,
              ),
            );
          },
          (failure) => emit(
            PokemonSearchCubitState.failure(message: failure.message),
          ),
        );
      },
      (failure) async => emit(
        PokemonSearchCubitState.failure(message: failure.message),
      ),
    );
  }
}
