import 'package:flutter/material.dart';

class PokemonSearchBar extends StatefulWidget {
  const PokemonSearchBar({this.onChanged, super.key});

  final ValueChanged<String>? onChanged;

  @override
  State<PokemonSearchBar> createState() => _PokemonSearchBarState();
}

class _PokemonSearchBarState extends State<PokemonSearchBar> {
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
    return SearchBar(
      controller: _searchController,
      hintText: 'Search Pokémon...',
      leading: const Icon(Icons.search),
      elevation: WidgetStateProperty.all(4),
      onChanged: widget.onChanged,
    );
  }
}
