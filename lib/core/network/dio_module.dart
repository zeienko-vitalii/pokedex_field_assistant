import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:pokedex_field_assistant/core/network/api_constants.dart';

@module
abstract class DioModule {
  @Named(ApiConstants.pokeApiName)
  @lazySingleton
  Dio pokeDio(BaseOptions baseOptions) => Dio(
    baseOptions.copyWith(baseUrl: ApiConstants.pokeApiBaseUrl),
  );

  @Named(ApiConstants.openMeteoApiName)
  @lazySingleton
  Dio openMeteoDio(BaseOptions baseOptions) => Dio(
    baseOptions.copyWith(baseUrl: ApiConstants.openMeteoBaseUrl),
  );

  @lazySingleton
  BaseOptions provideBaseOptions() => BaseOptions(
    connectTimeout: const Duration(seconds: 10),
    receiveTimeout: const Duration(seconds: 10),
    contentType: 'application/json',
  );
}
