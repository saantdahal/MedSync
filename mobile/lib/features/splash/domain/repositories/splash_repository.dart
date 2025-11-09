import 'package:medsyncplus/features/splash/domain/entities/splash_entity.dart';

abstract class SplashRepository {
  Future<SplashEntity> loadSplash();
}
