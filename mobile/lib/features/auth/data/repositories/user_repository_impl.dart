import 'package:injectable/injectable.dart';
import 'package:medsyncplus/core/network/api/api_handler.dart';
import 'package:medsyncplus/features/auth/data/mappers/user_mapper.dart';
import 'package:medsyncplus/features/auth/domain/entities/user_entity.dart';
import 'package:medsyncplus/features/auth/domain/repositories/user_repository.dart';

@Injectable(as: UserRepository)
class UserRepositoryImpl implements UserRepository {
  final ApiHandler apiHandler;

  UserRepositoryImpl(this.apiHandler);

  @override
  Future<List<UserEntity>> getAllUsers() async {
    final models = await apiHandler.getAllUsers();
    return models.map((model) => model.toEntity()).toList();
  }

  @override
  Future<UserEntity> createNewUser(UserEntity userEntity) async {
    final model = userEntity.toModel();
    final createdModel = await apiHandler.createNewUser(model.toJson());
    return createdModel.toEntity();
  }
}
