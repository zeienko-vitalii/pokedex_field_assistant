import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:pokedex_field_assistant/core/l10n/l10n_extensions.dart';

abstract class ErrorPageBuilder {
  static Widget buildErrorPage(BuildContext context, GoRouterState state) {
    final l10n = context.l10n;

    return Scaffold(
      body: SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('404', style: Theme.of(context).textTheme.headlineMedium),
            const SizedBox(height: 8),
            Text(
              l10n.pageNotFound,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ],
        ),
      ),
    );
  }
}
