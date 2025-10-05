import 'package:dartz/dartz.dart';
import 'package:e_commerce/Auth/Signup/data/data_source/localdatasource/signup_local_data_source.dart';
import 'package:e_commerce/Auth/Signup/data/data_source/signup_data_source.dart';
import 'package:e_commerce/Auth/Signup/data/model/register_response/user_signup.dart';
import 'package:e_commerce/Auth/Signup/data/model/signup_request.dart';
import 'package:e_commerce/shared/Errors/failure.dart';

class SignupRepo {
  final SignupDataSource _datasource;
  final SignupLocalDataSource _signupLocalDataSource;
    SignupRepo(this._datasource, this._signupLocalDataSource);
  Future<Either<User,Failure>> signup (SignupRequest request)async{
    try {
      final SignupResponse = await _datasource.signup(request);
      _signupLocalDataSource.savetoken(SignupResponse.token);
      return left(SignupResponse.user);
    } catch (e) {
      return right(Failure("Failed to sign up"));
    }
  }
}