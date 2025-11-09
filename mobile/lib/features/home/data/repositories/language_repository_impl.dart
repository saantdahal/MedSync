import 'package:injectable/injectable.dart';
import 'package:medsyncplus/config/localization/localization_service.dart';
import 'package:medsyncplus/features/home/domain/repositories/language_repository.dart';

@Injectable(as: LanguageRepository)
class LanguageRepositoryImpl implements LanguageRepository {
  @override
  Future<String> getCurrentLanguage() async {
    return await LocalizationService.getSavedLanguage();
  }

  @override
  Future<void> saveLanguage(String languageCode) async {
    await LocalizationService.saveLanguage(languageCode);
  }
}
