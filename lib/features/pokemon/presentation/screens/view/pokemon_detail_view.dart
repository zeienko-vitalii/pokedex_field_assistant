import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:pokedex_field_assistant/features/pokemon/presentation/cubit/pokemon_detail_cubit.dart';
import 'package:pokedex_field_assistant/features/pokemon/presentation/cubit/pokemon_detail_state.dart';
import 'package:pokedex_field_assistant/features/pokemon/presentation/screens/view/widgets/pokemon_abilities_section.dart';
import 'package:pokedex_field_assistant/features/pokemon/presentation/screens/view/widgets/pokemon_base_stats_section.dart';
import 'package:pokedex_field_assistant/features/pokemon/presentation/screens/view/widgets/pokemon_detail_header.dart';
import 'package:pokedex_field_assistant/features/pokemon/presentation/screens/view/widgets/pokemon_measurements_card.dart';

class PokemonDetailView extends StatelessWidget {
  const PokemonDetailView({required this.nameOrId, super.key});

  final String nameOrId;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: BlocBuilder<PokemonDetailCubit, PokemonDetailState>(
          builder: (context, state) {
            return state.when(
              initial: () => const Center(child: CircularProgressIndicator()),
              loading: () => const Center(child: CircularProgressIndicator()),
              failure: (message) => Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(message),
                    const SizedBox(height: 16),
                    ElevatedButton(
                      onPressed: () async {
                        await context
                            .read<PokemonDetailCubit>()
                            .loadPokemonDetails(nameOrId);
                      },
                      child: const Text('Retry'),
                    ),
                  ],
                ),
              ),
              success: (pokemon) => CustomScrollView(
                slivers: [
                  SliverAppBar(
                    pinned: true,
                    title: Text(pokemon.name),
                  ),
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          PokemonDetailHeader(pokemon: pokemon),
                          const SizedBox(height: 16),
                          PokemonMeasurementsCard(pokemon: pokemon),
                          const SizedBox(height: 16),
                          PokemonAbilitiesSection(abilities: pokemon.abilities),
                          const SizedBox(height: 16),
                          PokemonBaseStatsSection(stats: pokemon.stats),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
