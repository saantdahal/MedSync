import 'package:medsyncplus/features/home/data/models/language_model.dart';
import 'package:medsyncplus/features/home/domain/entities/language_entity.dart';

extension LanguageMapper on LanguageModel {
  LanguageEntity toEntity() {
    return LanguageEntity(
      code: code,
      name: name,
    );
  }
}

extension LanguageEntityMapper on LanguageEntity {
  LanguageModel toModel() {
    return LanguageModel(
      code: code,
      name: name,
    );
  }
}
