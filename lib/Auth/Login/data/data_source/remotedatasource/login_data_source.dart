import 'package:e_commerce/Auth/Login/data/models/login_request.dart';
import 'package:e_commerce/Auth/Login/data/models/login_response/login_response.dart';

abstract class LoginDataSource {
  Future<LoginResponse> login(LoginRequest request);
}
