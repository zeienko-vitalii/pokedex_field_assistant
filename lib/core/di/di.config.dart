// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:dio/dio.dart' as _i361;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:logger/logger.dart' as _i974;
import 'package:shared_preferences/shared_preferences.dart' as _i460;

import '../../features/bookmarks/data/bookmarks_di_module.dart' as _i453;
import '../../features/bookmarks/data/datasources/bookmarks_local_data_source.dart'
    as _i55;
import '../../features/bookmarks/data/repositories/bookmarks_repository_impl.dart'
    as _i1013;
import '../../features/bookmarks/domain/repositories/bookmarks_repository.dart'
    as _i1047;
import '../../features/bookmarks/presentation/cubit/bookmark_status_cubit.dart'
    as _i375;
import '../../features/bookmarks/presentation/cubit/bookmarks_cubit.dart'
    as _i197;
import '../../features/pokemon/data/api/pokemon_api_client.dart' as _i1057;
import '../../features/pokemon/data/repositories/pokemon_repository_impl.dart'
    as _i587;
import '../../features/pokemon/domain/repositories/pokemon_repository.dart'
    as _i837;
import '../../features/pokemon/presentation/cubit/pokemon_detail_cubit.dart'
    as _i716;
import '../../features/pokemon/presentation/cubit/pokemon_search_cubit.dart'
    as _i793;
import '../../features/weather_recommendations/data/api/open_meteo_api_client.dart'
    as _i1011;
import '../../features/weather_recommendations/data/repositories/weather_recommendations_repository_impl.dart'
    as _i32;
import '../../features/weather_recommendations/domain/repositories/weather_recommendations_repository.dart'
    as _i1036;
import '../network/dio_module.dart' as _i614;
import 'core_services_di_module.dart' as _i739;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  Future<_i174.GetIt> init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) async {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final bookmarksDiModule = _$BookmarksDiModule();
    final coreServicesDiModule = _$CoreServicesDiModule();
    final dioModule = _$DioModule();
    await gh.factoryAsync<_i460.SharedPreferences>(
      () => bookmarksDiModule.preferences,
      preResolve: true,
    );
    gh.lazySingleton<_i974.Logger>(() => coreServicesDiModule.provideLogger());
    gh.lazySingleton<_i361.BaseOptions>(() => dioModule.provideBaseOptions());
    gh.lazySingleton<_i55.BookmarksLocalDataSource>(
      () => _i55.BookmarksLocalDataSourceImpl(gh<_i460.SharedPreferences>()),
    );
    gh.lazySingleton<_i1047.BookmarksRepository>(
      () => _i1013.BookmarksRepositoryImpl(gh<_i55.BookmarksLocalDataSource>()),
    );
    gh.lazySingleton<_i361.Dio>(
      () => dioModule.pokeDio(gh<_i361.BaseOptions>()),
      instanceName: 'pokeApi',
    );
    gh.lazySingleton<_i361.Dio>(
      () => dioModule.openMeteoDio(gh<_i361.BaseOptions>()),
      instanceName: 'openMeteoApi',
    );
    gh.factory<_i375.BookmarkStatusCubit>(
      () => _i375.BookmarkStatusCubit(gh<_i1047.BookmarksRepository>()),
    );
    gh.factory<_i197.BookmarksCubit>(
      () => _i197.BookmarksCubit(gh<_i1047.BookmarksRepository>()),
    );
    gh.lazySingleton<_i1011.OpenMeteoApiClient>(
      () => _i1011.OpenMeteoApiClientImpl(
        gh<_i361.Dio>(instanceName: 'openMeteoApi'),
      ),
    );
    gh.lazySingleton<_i1057.PokemonApiClient>(
      () => _i1057.PokemonApiClientImpl(gh<_i361.Dio>(instanceName: 'pokeApi')),
    );
    gh.lazySingleton<_i837.PokemonRepository>(
      () => _i587.PokemonRepositoryImpl(gh<_i1057.PokemonApiClient>()),
    );
    gh.lazySingleton<_i1036.WeatherRecommendationsRepository>(
      () => _i32.WeatherRecommendationsRepositoryImpl(
        gh<_i1011.OpenMeteoApiClient>(),
      ),
    );
    gh.factory<_i716.PokemonDetailCubit>(
      () => _i716.PokemonDetailCubit(gh<_i837.PokemonRepository>()),
    );
    gh.factory<_i793.PokemonSearchCubit>(
      () => _i793.PokemonSearchCubit(
        gh<_i837.PokemonRepository>(),
        gh<_i1036.WeatherRecommendationsRepository>(),
      ),
    );
    return this;
  }
}

class _$BookmarksDiModule extends _i453.BookmarksDiModule {}

class _$CoreServicesDiModule extends _i739.CoreServicesDiModule {}

class _$DioModule extends _i614.DioModule {}
