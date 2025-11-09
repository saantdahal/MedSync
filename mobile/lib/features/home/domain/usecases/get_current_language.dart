import 'package:injectable/injectable.dart';
import 'package:medsyncplus/features/home/domain/repositories/language_repository.dart';

@Injectable()
class GetCurrentLanguageUseCase {
  final LanguageRepository repository;

  GetCurrentLanguageUseCase(this.repository);

  Future<String> call() {
    return repository.getCurrentLanguage();
  }
}
