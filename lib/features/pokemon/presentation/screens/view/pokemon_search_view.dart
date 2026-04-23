import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pokedex_field_assistant/app/navigation/routes/root_route.dart';
import 'package:pokedex_field_assistant/features/bookmarks/data/mappers/bookmarked_pokemon_mapper.dart';
import 'package:pokedex_field_assistant/features/bookmarks/presentation/cubit/bookmarks_cubit.dart';
import 'package:pokedex_field_assistant/features/bookmarks/presentation/cubit/bookmarks_state.dart';
import 'package:pokedex_field_assistant/features/pokemon/domain/entities/pokemon_list_item.dart';
import 'package:pokedex_field_assistant/features/pokemon/presentation/cubit/pokemon_search_cubit.dart';
import 'package:pokedex_field_assistant/features/pokemon/presentation/cubit/pokemon_search_cubit_state.dart';
import 'package:pokedex_field_assistant/features/pokemon/presentation/screens/view/pokemon_search_bar.dart';
import 'package:pokedex_field_assistant/features/weather_recommendations/domain/entities/weather_location.dart';
import 'package:pokedex_field_assistant/features/weather_recommendations/domain/entities/weather_recommendation.dart';

class PokemonSearchView extends StatelessWidget {
  const PokemonSearchView({super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Pokédex Field Assistant'),
          actions: [
            IconButton(
              tooltip: 'Saved Pokemon',
              onPressed: () => const BookmarksRoute().go(context),
              icon: const Icon(Icons.bookmarks),
            ),
          ],
        ),
        body: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  PokemonSearchBar(
                    onChanged: (query) async {
                      await context.read<PokemonSearchCubit>().searchPokemon(
                        query,
                      );
                    },
                  ),
                  const SizedBox(height: 12),
                  FilledButton.icon(
                    onPressed: () async {
                      final location = await showDialog<WeatherLocation>(
                        context: context,
                        builder: (_) => const _WeatherLocationDialog(),
                      );
                      if (location == null || !context.mounted) {
                        return;
                      }

                      await context
                          .read<PokemonSearchCubit>()
                          .recommendByWeather(location);
                    },
                    icon: const Icon(Icons.wb_sunny),
                    label: const Text('Suggest by Weather'),
                  ),
                ],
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
                    success: (query, results, recommendation) =>
                        BlocBuilder<BookmarksCubit, BookmarksState>(
                          builder: (context, bookmarksState) {
                            final bookmarkedIds = bookmarksState.maybeWhen(
                              success: (bookmarks) => bookmarks
                                  .map((bookmark) => bookmark.id)
                                  .toSet(),
                              orElse: () => <int>{},
                            );

                            return Column(
                              children: [
                                if (recommendation != null)
                                  _WeatherRecommendationSummary(
                                    recommendation: recommendation,
                                  ),
                                Expanded(
                                  child: ListView.builder(
                                    itemCount: results.length,
                                    itemBuilder: (context, index) {
                                      final pokemon = results[index];
                                      return _PokemonSearchResultTile(
                                        pokemon: pokemon,
                                        isBookmarked: bookmarkedIds.contains(
                                          pokemon.id,
                                        ),
                                        onBookmarkPressed: () async {
                                          await context
                                              .read<BookmarksCubit>()
                                              .toggleBookmark(
                                                pokemon.toBookmark(),
                                              );
                                        },
                                        onTap: () => PokemonDetailsRoute(
                                          name: pokemon.name,
                                        ).go(context),
                                      );
                                    },
                                  ),
                                ),
                              ],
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

class _WeatherLocationDialog extends StatelessWidget {
  const _WeatherLocationDialog();

  @override
  Widget build(BuildContext context) {
    return SimpleDialog(
      title: const Text('Choose location'),
      children: [
        for (final location in WeatherLocation.values)
          SimpleDialogOption(
            onPressed: () => Navigator.of(context).pop(location),
            child: Text(location.name),
          ),
      ],
    );
  }
}

class _WeatherRecommendationSummary extends StatelessWidget {
  const _WeatherRecommendationSummary({required this.recommendation});

  final WeatherRecommendation recommendation;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.secondaryContainer,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Text(
            '${recommendation.location.name} · '
            '${_formatTemperature(recommendation.temperatureCelsius)}°C · '
            '${recommendation.pokemonType}-type recommendation',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: Theme.of(context).colorScheme.onSecondaryContainer,
            ),
          ),
        ),
      ),
    );
  }

  String _formatTemperature(double temperature) {
    if (temperature == temperature.roundToDouble()) {
      return temperature.toStringAsFixed(0);
    }

    return temperature.toStringAsFixed(1);
  }
}

class _PokemonSearchResultTile extends StatelessWidget {
  const _PokemonSearchResultTile({
    required this.pokemon,
    required this.isBookmarked,
    required this.onBookmarkPressed,
    this.onTap,
  });

  final PokemonListItem pokemon;
  final bool isBookmarked;
  final VoidCallback onBookmarkPressed;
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
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          IconButton(
            tooltip: isBookmarked ? 'Remove bookmark' : 'Save bookmark',
            onPressed: onBookmarkPressed,
            icon: Icon(
              isBookmarked ? Icons.bookmark : Icons.bookmark_border,
            ),
          ),
          const Icon(Icons.chevron_right),
        ],
      ),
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
