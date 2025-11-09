import 'package:injectable/injectable.dart';
import 'package:medsyncplus/features/splash/domain/repositories/splash_repository.dart';
import 'package:medsyncplus/features/splash/domain/entities/splash_entity.dart';

@Injectable()
class LoadSplashUseCase {
  final SplashRepository repository;

  LoadSplashUseCase(this.repository);

  Future<SplashEntity> call() {
    return repository.loadSplash();
  }
}
