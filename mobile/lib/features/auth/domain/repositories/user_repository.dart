import 'package:medsyncplus/features/auth/domain/entities/user_entity.dart';

abstract class UserRepository {
  Future<List<UserEntity>> getAllUsers();
  Future<UserEntity> createNewUser(UserEntity userEntity);
}
