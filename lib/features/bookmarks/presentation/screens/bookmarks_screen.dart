import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pokedex_field_assistant/core/di/di.dart';
import 'package:pokedex_field_assistant/features/bookmarks/presentation/cubit/bookmarks_cubit.dart';
import 'package:pokedex_field_assistant/features/bookmarks/presentation/screens/view/bookmarks_view.dart';

class BookmarksScreen extends StatelessWidget {
  const BookmarksScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) {
        final cubit = getIt<BookmarksCubit>();
        unawaited(cubit.loadBookmarks());
        return cubit;
      },
      child: const BookmarksView(),
    );
  }
}
