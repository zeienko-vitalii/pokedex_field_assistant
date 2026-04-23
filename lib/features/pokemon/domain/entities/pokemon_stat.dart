import 'package:freezed_annotation/freezed_annotation.dart';

part 'pokemon_stat.freezed.dart';

@freezed
abstract class PokemonStat with _$PokemonStat {
  const factory PokemonStat({
    required String name,
    required int baseValue,
  }) = _PokemonStat;
}
