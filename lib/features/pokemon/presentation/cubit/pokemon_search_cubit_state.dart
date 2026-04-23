import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:pokedex_field_assistant/features/pokemon/domain/entities/pokemon_list_item.dart';
import 'package:pokedex_field_assistant/features/weather_recommendations/domain/entities/weather_recommendation.dart';

part 'pokemon_search_cubit_state.freezed.dart';

@freezed
class PokemonSearchCubitState with _$PokemonSearchCubitState {
  const factory PokemonSearchCubitState.initial() = _PokemonSearchCubitState;
  const factory PokemonSearchCubitState.loading() =
      _PokemonSearchCubitStateLoading;
  const factory PokemonSearchCubitState.empty() = _PokemonSearchCubitStateEmpty;
  const factory PokemonSearchCubitState.failure({required String message}) =
      _PokemonSearchCubitStateFailure;
  const factory PokemonSearchCubitState.success({
    required String query,
    required List<PokemonListItem> results,
    WeatherRecommendation? recommendation,
  }) = _PokemonSearchCubitStateSuccess;
}
