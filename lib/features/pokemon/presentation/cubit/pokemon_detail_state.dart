import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:pokedex_field_assistant/features/pokemon/domain/entities/pokemon_details.dart';

part 'pokemon_detail_state.freezed.dart';

@freezed
abstract class PokemonDetailState with _$PokemonDetailState {
  const factory PokemonDetailState.initial() = _Initial;
  const factory PokemonDetailState.loading() = _Loading;
  const factory PokemonDetailState.success({
    required PokemonDetails pokemon,
  }) = _Success;
  const factory PokemonDetailState.failure({
    required String message,
  }) = _Failure;
}
