import 'package:injectable/injectable.dart';
import 'package:medsyncplus/core/network/api/api_handler.dart';
import 'package:medsyncplus/features/data/models/user_model.dart';

abstract class UserRepository {
  Future<List<UserModel>> getAllUsers();
  Future<UserModel> createNewUser(UserModel userModel);
}

@Injectable(as: UserRepository)
class UserRepositoryImpl implements UserRepository {
  final ApiHandler apiHandler;

  UserRepositoryImpl(this.apiHandler);

  @override
  Future<List<UserModel>> getAllUsers() async {
    return await apiHandler.getAllUsers();
  }

  @override
  Future<UserModel> createNewUser(UserModel userModel) async {
    // Don't forget to convert the model to json
    return await apiHandler.createNewUser(userModel.toJson());
  }
}
