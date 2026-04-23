import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pokedex_field_assistant/core/di/di.dart';
import 'package:pokedex_field_assistant/features/bookmarks/presentation/cubit/bookmarks_cubit.dart';
import 'package:pokedex_field_assistant/features/pokemon/presentation/cubit/pokemon_search_cubit.dart';
import 'package:pokedex_field_assistant/features/pokemon/presentation/screens/view/pokemon_search_view.dart';

class PokemonSearchScreen extends StatelessWidget {
  const PokemonSearchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (_) {
            final cubit = getIt<PokemonSearchCubit>();

            unawaited(cubit.loadInitialPokemon());

            return cubit;
          },
        ),
        BlocProvider(
          create: (_) {
            final cubit = getIt<BookmarksCubit>();

            unawaited(cubit.loadBookmarks());

            return cubit;
          },
        ),
      ],
      child: const PokemonSearchView(),
    );
  }
}
