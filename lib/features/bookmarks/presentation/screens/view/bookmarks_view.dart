import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pokedex_field_assistant/app/navigation/routes/root_route.dart';
import 'package:pokedex_field_assistant/features/bookmarks/domain/entities/bookmarked_pokemon.dart';
import 'package:pokedex_field_assistant/features/bookmarks/presentation/cubit/bookmarks_cubit.dart';
import 'package:pokedex_field_assistant/features/bookmarks/presentation/cubit/bookmarks_state.dart';

class BookmarksView extends StatelessWidget {
  const BookmarksView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Saved Pokemon')),
      body: BlocBuilder<BookmarksCubit, BookmarksState>(
        builder: (context, state) {
          return state.when(
            initial: () => const Center(child: CircularProgressIndicator()),
            loading: () => const Center(child: CircularProgressIndicator()),
            empty: () => const Center(child: Text('No saved Pokemon yet')),
            failure: (message) => Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(message),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: () async {
                      await context.read<BookmarksCubit>().loadBookmarks();
                    },
                    child: const Text('Retry'),
                  ),
                ],
              ),
            ),
            success: (bookmarks) => ListView.builder(
              itemCount: bookmarks.length,
              itemBuilder: (context, index) {
                final bookmark = bookmarks[index];
                return _BookmarkedPokemonTile(
                  bookmark: bookmark,
                  onTap: () => PokemonDetailsRoute(
                    name: bookmark.name,
                  ).go(context),
                );
              },
            ),
          );
        },
      ),
    );
  }
}

class _BookmarkedPokemonTile extends StatelessWidget {
  const _BookmarkedPokemonTile({
    required this.bookmark,
    required this.onTap,
  });

  final BookmarkedPokemon bookmark;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: _BookmarkThumbnail(spriteUrl: bookmark.spriteUrl),
      title: Text(bookmark.name),
      subtitle: Align(
        alignment: Alignment.centerLeft,
        child: Chip(
          label: Text(bookmark.primaryType),
          visualDensity: VisualDensity.compact,
        ),
      ),
      trailing: const Icon(Icons.chevron_right),
      onTap: onTap,
    );
  }
}

class _BookmarkThumbnail extends StatelessWidget {
  const _BookmarkThumbnail({required this.spriteUrl});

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
              ),
      ),
    );
  }
}
