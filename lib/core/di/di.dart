import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';
import 'package:pokedex_field_assistant/core/di/di.config.dart';

final GetIt getIt = GetIt.instance;

@InjectableInit(
  preferRelativeImports: true,
)
Future<void> configureDependencies() async {
  await getIt.init();
}
