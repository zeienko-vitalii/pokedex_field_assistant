import 'package:flutter/material.dart';
import 'package:pokedex_field_assistant/features/pokemon/domain/entities/pokemon_details.dart';

class PokemonMeasurementsCard extends StatelessWidget {
  const PokemonMeasurementsCard({required this.pokemon, super.key});

  final PokemonDetails pokemon;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Measurements',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Column(
                  children: [
                    Text(
                      '${pokemon.height / 10}m',
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const Text('Height'),
                  ],
                ),
                Column(
                  children: [
                    Text(
                      '${pokemon.weight / 10}kg',
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const Text('Weight'),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
