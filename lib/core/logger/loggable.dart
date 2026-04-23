import 'package:logger/logger.dart';
import 'package:pokedex_field_assistant/core/di/di.dart';

mixin Loggable {
  Logger get logger => getIt<Logger>();
}
