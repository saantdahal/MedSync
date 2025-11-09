import 'package:injectable/injectable.dart';
import 'package:medsyncplus/features/home/domain/repositories/language_repository.dart';

@Injectable()
class SaveLanguageUseCase {
  final LanguageRepository repository;

  SaveLanguageUseCase(this.repository);

  Future<void> call(String languageCode) {
    return repository.saveLanguage(languageCode);
  }
}
