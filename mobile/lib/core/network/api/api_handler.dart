import 'package:dio/dio.dart';
import 'package:medsyncplus/features/auth/data/models/user_model.dart';
import 'package:retrofit/retrofit.dart';

part 'api_handler.g.dart';

@RestApi()
abstract class ApiHandler {
  factory ApiHandler(Dio dio, {String baseUrl}) = _ApiHandler;
// User APIs
  @GET('/users')
  @Extra(<String, Object>{
    'authRequired': false,
  })
  // This is the Extra Property that can be used in the Interceptors
  // For this api, we don't need to check the auth token
  Future<List<UserModel>> getAllUsers();

  @POST('/users')
  @Extra(<String, Object>{
    'authRequired': false,
  })
  Future<UserModel> createNewUser(@Body() Map<String, dynamic> userModel);
// Auth Api
}
