import 'package:logger/logger.dart';

mixin Loggable {
  // TODO(Vitaly): use get_it to retrive the logger instance
  Logger get logger => Logger();
}
