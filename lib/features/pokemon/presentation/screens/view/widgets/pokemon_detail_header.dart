import 'package:flutter/material.dart';
import 'package:pokedex_field_assistant/features/pokemon/domain/entities/pokemon_details.dart';

class PokemonDetailHeader extends StatelessWidget {
  const PokemonDetailHeader({required this.pokemon, super.key});

  final PokemonDetails pokemon;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Sprite/Image
        if (pokemon.spriteUrl != null)
          Container(
            height: 200,
            decoration: BoxDecoration(
              color: Colors.grey[200],
              borderRadius: BorderRadius.circular(12),
            ),
            child: Image.network(
              pokemon.spriteUrl!,
              fit: BoxFit.contain,
              errorBuilder: (context, error, stackTrace) {
                return const Center(
                  child: Icon(Icons.image_not_supported),
                );
              },
            ),
          )
        else
          Container(
            height: 200,
            decoration: BoxDecoration(
              color: Colors.grey[200],
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Center(
              child: Icon(Icons.image_not_supported),
            ),
          ),
        const SizedBox(height: 16),
        // Types
        if (pokemon.types.isNotEmpty)
          Wrap(
            spacing: 8,
            children: [
              for (final type in pokemon.types)
                Chip(
                  label: Text(type),
                  backgroundColor: Colors.blue[100],
                ),
            ],
          ),
      ],
    );
  }
}
