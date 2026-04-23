import 'package:injectable/injectable.dart';
import 'package:shared_preferences/shared_preferences.dart';

@module
abstract class BookmarksDiModule {
  @preResolve
  Future<SharedPreferences> get preferences => SharedPreferences.getInstance();
}
