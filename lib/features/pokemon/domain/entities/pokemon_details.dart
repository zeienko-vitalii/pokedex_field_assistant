import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:pokedex_field_assistant/features/pokemon/domain/entities/pokemon_stat.dart';

part 'pokemon_details.freezed.dart';

@freezed
abstract class PokemonDetails with _$PokemonDetails {
  const factory PokemonDetails({
    required int id,
    required String name,
    required int height,
    required int weight,
    required String? spriteUrl,
    required List<String> types,
    required List<String> abilities,
    required List<PokemonStat> stats,
  }) = _PokemonDetails;
}
