// dart format width=80
// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:dio/dio.dart' as _i361;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:medsyncplus/core/di/depedency_injection.dart' as _i9;
import 'package:medsyncplus/core/network/api/api_handler.dart' as _i196;
import 'package:medsyncplus/features/data/repositories/user_repositories.dart'
    as _i187;
import 'package:shared_preferences/shared_preferences.dart' as _i460;

extension GetItInjectableX on _i174.GetIt {
// initializes the registration of main-scope dependencies inside of GetIt
  Future<_i174.GetIt> init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) async {
    final gh = _i526.GetItHelper(
      this,
      environment,
      environmentFilter,
    );
    final appModule = _$AppModule();
    await gh.factoryAsync<_i460.SharedPreferences>(
      () => appModule.prefs,
      preResolve: true,
    );
    await gh.factoryAsync<bool>(
      () => appModule.getBool,
      preResolve: true,
    );
    gh.lazySingleton<_i361.Dio>(() => appModule.dio);
    gh.lazySingleton<_i196.ApiHandler>(() => appModule.apiHandler);
    gh.factory<_i187.UserRepository>(
        () => _i187.UserRepositoryImpl(gh<_i196.ApiHandler>()));
    return this;
  }
}

class _$AppModule extends _i9.AppModule {}
