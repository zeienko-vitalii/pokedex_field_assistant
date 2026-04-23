import 'package:flutter/material.dart';
import 'package:pokedex_field_assistant/features/pokemon/domain/entities/pokemon_stat.dart';

class PokemonBaseStatsSection extends StatelessWidget {
  const PokemonBaseStatsSection({required this.stats, super.key});

  final List<PokemonStat> stats;

  @override
  Widget build(BuildContext context) {
    if (stats.isEmpty) {
      return const SizedBox.shrink();
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Base Stats',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 12),
        ...stats.map((stat) {
          return Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      stat.name,
                      style: const TextStyle(fontWeight: FontWeight.w500),
                    ),
                    Text(
                      stat.baseValue.toString(),
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                ClipRRect(
                  borderRadius: BorderRadius.circular(4),
                  child: LinearProgressIndicator(
                    value: stat.baseValue / 255,
                    minHeight: 8,
                    backgroundColor: Colors.grey[300],
                    valueColor: AlwaysStoppedAnimation<Color>(
                      _getStatColor(stat.baseValue),
                    ),
                  ),
                ),
              ],
            ),
          );
        }),
      ],
    );
  }

  Color _getStatColor(int value) {
    if (value < 50) {
      return Colors.red;
    } else if (value < 100) {
      return Colors.orange;
    } else if (value < 150) {
      return Colors.yellow[700]!;
    } else {
      return Colors.green;
    }
  }
}
