import 'package:medsyncplus/features/auth/domain/entities/user_entity.dart';
import 'package:medsyncplus/features/auth/domain/repositories/user_repository.dart';

class GetAllUsersUseCase {
  final UserRepository repository;

  GetAllUsersUseCase(this.repository);

  Future<List<UserEntity>> call() {
    return repository.getAllUsers();
  }
}
