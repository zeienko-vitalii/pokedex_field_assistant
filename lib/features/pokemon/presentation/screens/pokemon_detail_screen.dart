import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pokedex_field_assistant/core/di/di.dart';
import 'package:pokedex_field_assistant/features/bookmarks/presentation/cubit/bookmark_status_cubit.dart';
import 'package:pokedex_field_assistant/features/pokemon/presentation/cubit/pokemon_detail_cubit.dart';
import 'package:pokedex_field_assistant/features/pokemon/presentation/screens/view/pokemon_detail_view.dart';

class PokemonDetailScreen extends StatelessWidget {
  const PokemonDetailScreen({
    required this.nameOrId,
    super.key,
  });

  final String nameOrId;

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (_) {
            final cubit = getIt<PokemonDetailCubit>();
            unawaited(cubit.loadPokemonDetails(nameOrId));
            return cubit;
          },
        ),
        BlocProvider(create: (_) => getIt<BookmarkStatusCubit>()),
      ],
      child: PokemonDetailView(nameOrId: nameOrId),
    );
  }
}
