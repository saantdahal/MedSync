import 'package:medsyncplus/features/auth/domain/entities/user_entity.dart';
import 'package:medsyncplus/features/auth/domain/repositories/user_repository.dart';

class CreateNewUserUseCase {
  final UserRepository repository;

  CreateNewUserUseCase(this.repository);

  Future<UserEntity> call(UserEntity userEntity) {
    return repository.createNewUser(userEntity);
  }
}
