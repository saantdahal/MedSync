import 'package:medsyncplus/features/splash/data/models/splash_model.dart';
import 'package:medsyncplus/features/splash/domain/entities/splash_entity.dart';

extension SplashMapper on SplashModel {
  SplashEntity toEntity() {
    return SplashEntity(isLoaded: isLoaded);
  }
}

extension SplashEntityMapper on SplashEntity {
  SplashModel toModel() {
    return SplashModel(isLoaded: isLoaded);
  }
}
