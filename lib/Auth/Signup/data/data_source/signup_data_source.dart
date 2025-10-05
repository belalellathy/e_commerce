import 'package:e_commerce/Auth/Signup/data/model/register_response/signup_response.dart';
import 'package:e_commerce/Auth/Signup/data/model/signup_request.dart';

abstract class SignupDataSource {
  Future<SignupResponse> signup(SignupRequest request);
}
