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
import 'package:shared_preferences/shared_preferences.dart' as _i460;

import '../../features/auth/data/repositories/user_repository_impl.dart'
    as _i687;
import '../../features/auth/domain/repositories/user_repository.dart' as _i926;
import '../../features/home/data/repositories/language_repository_impl.dart'
    as _i427;
import '../../features/home/domain/repositories/language_repository.dart'
    as _i456;
import '../../features/home/domain/usecases/get_current_language.dart' as _i315;
import '../../features/home/domain/usecases/save_language.dart' as _i321;
import '../../features/home/presentation/bloc/home_bloc.dart' as _i202;
import '../../features/splash/data/repositories/splash_repository_impl.dart'
    as _i554;
import '../../features/splash/domain/repositories/splash_repository.dart'
    as _i210;
import '../../features/splash/domain/usecases/load_splash.dart' as _i812;
import '../../features/splash/presentation/bloc/splash_bloc.dart' as _i442;
import '../network/api/api_handler.dart' as _i196;
import 'dependency_injection.dart' as _i9;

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
    gh.factory<_i210.SplashRepository>(() => _i554.SplashRepositoryImpl());
    gh.factory<_i456.LanguageRepository>(() => _i427.LanguageRepositoryImpl());
    gh.factory<_i321.SaveLanguageUseCase>(
        () => _i321.SaveLanguageUseCase(gh<_i456.LanguageRepository>()));
    gh.factory<_i315.GetCurrentLanguageUseCase>(
        () => _i315.GetCurrentLanguageUseCase(gh<_i456.LanguageRepository>()));
    gh.factory<_i926.UserRepository>(
        () => _i687.UserRepositoryImpl(gh<_i196.ApiHandler>()));
    gh.factory<_i812.LoadSplashUseCase>(
        () => _i812.LoadSplashUseCase(gh<_i210.SplashRepository>()));
    gh.factory<_i202.HomeBloc>(() => _i202.HomeBloc(
          getCurrentLanguageUseCase: gh<_i315.GetCurrentLanguageUseCase>(),
          saveLanguageUseCase: gh<_i321.SaveLanguageUseCase>(),
        ));
    gh.factory<_i442.SplashBloc>(() =>
        _i442.SplashBloc(loadSplashUseCase: gh<_i812.LoadSplashUseCase>()));
    return this;
  }
}

class _$AppModule extends _i9.AppModule {}
