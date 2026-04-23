import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:mocktail/mocktail.dart';
import 'package:pokedex_field_assistant/app/navigation/routes/error_page_builder.dart';

import '../../../helpers/pump_app.dart';

class MockGoRouterState extends Mock implements GoRouterState {}

void main() {
  testWidgets('shows 404 content and action', (tester) async {
    await tester.pumpApp(
      Builder(
        builder: (context) => ErrorPageBuilder.buildErrorPage(
          context,
          MockGoRouterState(),
        ),
      ),
    );

    expect(find.text('404'), findsOneWidget);
    expect(find.text('Page not found'), findsOneWidget);
  });
}
