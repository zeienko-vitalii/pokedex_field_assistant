import 'package:pokedex_field_assistant/app/app.dart';
import 'package:pokedex_field_assistant/bootstrap.dart';

Future<void> main() async {
  await bootstrap(() => const App());
}
