import 'package:flutter/material.dart';

class PokemonAbilitiesSection extends StatelessWidget {
  const PokemonAbilitiesSection({required this.abilities, super.key});

  final List<String> abilities;

  @override
  Widget build(BuildContext context) {
    if (abilities.isEmpty) {
      return const SizedBox.shrink();
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Abilities',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (final ability in abilities)
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 8,
                ),
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(ability),
              ),
          ],
        ),
      ],
    );
  }
}
