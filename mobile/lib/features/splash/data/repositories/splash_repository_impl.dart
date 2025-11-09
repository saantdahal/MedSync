import 'package:injectable/injectable.dart';
import 'package:medsyncplus/features/splash/domain/entities/splash_entity.dart';
import 'package:medsyncplus/features/splash/domain/repositories/splash_repository.dart';

@Injectable(as: SplashRepository)
class SplashRepositoryImpl implements SplashRepository {
  @override
  Future<SplashEntity> loadSplash() async {
    // Simulate loading
    await Future.delayed(const Duration(seconds: 3));
    return SplashEntity(isLoaded: true);
  }
}
