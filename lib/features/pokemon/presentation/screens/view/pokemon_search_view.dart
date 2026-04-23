import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pokedex_field_assistant/app/navigation/routes/root_route.dart';
import 'package:pokedex_field_assistant/features/pokemon/domain/entities/pokemon_list_item.dart';
import 'package:pokedex_field_assistant/features/pokemon/presentation/cubit/pokemon_search_cubit.dart';
import 'package:pokedex_field_assistant/features/pokemon/presentation/cubit/pokemon_search_cubit_state.dart';
import 'package:pokedex_field_assistant/features/pokemon/presentation/screens/view/pokemon_search_bar.dart';

class PokemonSearchView extends StatelessWidget {
  const PokemonSearchView({super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Pokédex Field Assistant'),
        ),
        body: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(16),
              child: PokemonSearchBar(
                onChanged: (query) async {
                  await context.read<PokemonSearchCubit>().searchPokemon(
                    query,
                  );
                },
              ),
            ),
            Expanded(
              child: BlocBuilder<PokemonSearchCubit, PokemonSearchCubitState>(
                builder: (context, state) {
                  return state.when(
                    initial: () => const Center(
                      child: CircularProgressIndicator(),
                    ),
                    loading: () => const Center(
                      child: CircularProgressIndicator(),
                    ),
                    empty: () => const Center(
                      child: Text('No Pokémon found'),
                    ),
                    failure: (message) => Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(message),
                          const SizedBox(height: 16),
                          ElevatedButton(
                            onPressed: () async {
                              await context
                                  .read<PokemonSearchCubit>()
                                  .loadInitialPokemon();
                            },
                            child: const Text('Retry'),
                          ),
                        ],
                      ),
                    ),
                    success: (query, results) => ListView.builder(
                      itemCount: results.length,
                      itemBuilder: (context, index) {
                        final pokemon = results[index];
                        return _PokemonSearchResultTile(
                          pokemon: pokemon,
                          onTap: () => PokemonDetailsRoute(
                            name: pokemon.name,
                          ).go(context),
                        );
                      },
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _PokemonSearchResultTile extends StatelessWidget {
  const _PokemonSearchResultTile({
    required this.pokemon,
    this.onTap,
  });

  final PokemonListItem pokemon;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: _PokemonThumbnail(spriteUrl: pokemon.spriteUrl),
      title: Text(pokemon.name),
      subtitle: Align(
        alignment: Alignment.centerLeft,
        child: Chip(
          label: Text(pokemon.primaryType),
          visualDensity: VisualDensity.compact,
        ),
      ),
      trailing: const Icon(Icons.chevron_right),
      onTap: onTap,
    );
  }
}

class _PokemonThumbnail extends StatelessWidget {
  const _PokemonThumbnail({required this.spriteUrl});

  final String? spriteUrl;

  @override
  Widget build(BuildContext context) {
    final url = spriteUrl;

    return SizedBox.square(
      dimension: 56,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.surfaceContainerHighest,
          borderRadius: BorderRadius.circular(8),
        ),
        child: url == null
            ? const Icon(Icons.catching_pokemon)
            : Image.network(
                url,
                fit: BoxFit.contain,
                errorBuilder: (context, error, stackTrace) => const Icon(
                  Icons.catching_pokemon,
                ),
                loadingBuilder: (context, child, loadingProgress) {
                  if (loadingProgress == null) {
                    return child;
                  }

                  return const Center(
                    child: SizedBox.square(
                      dimension: 20,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    ),
                  );
                },
              ),
      ),
    );
  }
}
