import 'package:pokedex_field_assistant/features/pokemon/domain/entities/pokemon_stat.dart';

final class PokemonDetails {
  const PokemonDetails({
    required this.id,
    required this.name,
    required this.height,
    required this.weight,
    required this.spriteUrl,
    required this.types,
    required this.abilities,
    required this.stats,
  });

  final int id;
  final String name;
  final int height;
  final int weight;
  final String? spriteUrl;
  final List<String> types;
  final List<String> abilities;
  final List<PokemonStat> stats;
}
