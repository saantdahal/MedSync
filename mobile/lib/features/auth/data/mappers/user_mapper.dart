import 'package:medsyncplus/features/auth/data/models/user_model.dart';
import 'package:medsyncplus/features/auth/domain/entities/user_entity.dart';

extension UserMapper on UserModel {
  UserEntity toEntity() {
    return UserEntity(
      id: id,
      name: name,
      email: email,
    );
  }
}

extension UserEntityMapper on UserEntity {
  UserModel toModel() {
    return UserModel(
      id: id,
      name: name,
      email: email,
    );
  }
}
