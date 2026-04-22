import 'package:injectable/injectable.dart';
import 'package:logger/logger.dart';

@module
abstract class CoreServicesDiModule {
  @lazySingleton
  Logger provideLogger() => Logger();
}
