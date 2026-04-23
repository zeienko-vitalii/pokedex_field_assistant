import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pokedex_field_assistant/features/pokemon/presentation/cubit/pokemon_search_cubit_cubit.dart';
import 'package:pokedex_field_assistant/features/pokemon/presentation/cubit/pokemon_search_cubit_state.dart';
import 'package:pokedex_field_assistant/features/pokemon/presentation/screens/view/pokemon_search_bar.dart';

class PokemonSearchView extends StatefulWidget {
  const PokemonSearchView({super.key});

  @override
  State<PokemonSearchView> createState() => _PokemonSearchViewState();
}

class _PokemonSearchViewState extends State<PokemonSearchView> {
  late final TextEditingController _searchController;

  @override
  void initState() {
    super.initState();
    _searchController = TextEditingController();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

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
                  await context.read<PokemonSearchCubitCubit>().searchPokemon(
                    query,
                  );
                },
              ),
            ),
            Expanded(
              child:
                  BlocBuilder<PokemonSearchCubitCubit, PokemonSearchCubitState>(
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
                                      .read<PokemonSearchCubitCubit>()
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
                            return ListTile(
                              title: Text(pokemon.name),
                              trailing: const Icon(Icons.chevron_right),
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
