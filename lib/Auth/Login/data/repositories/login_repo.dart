
import 'package:dartz/dartz.dart';
import 'package:e_commerce/Auth/Login/data/data_source/Localdatasource/login_local_data_source.dart';
import 'package:e_commerce/Auth/Login/data/data_source/remotedatasource/login_data_source.dart';
import 'package:e_commerce/Auth/Login/data/models/login_request.dart';
import 'package:e_commerce/Auth/Login/data/models/login_response/login_response.dart';
import 'package:e_commerce/Auth/Login/data/models/login_response/user_login.dart';
import 'package:e_commerce/shared/Errors/app_exceptions.dart';
import 'package:e_commerce/shared/Errors/failure.dart';
class LoginRepo {
  final LoginDataSource _loginDataSource;
  final LoginLocalDataSource login_local_data_source;
  const LoginRepo(this._loginDataSource,this.login_local_data_source);

  Future <Either<User, Failure>> login (LoginRequest request )async{
  try {final LoginResponse response = await _loginDataSource.login(request);
    login_local_data_source.savetoken(response.token);
  return Left(response.user);}
  on AppExceptions catch (e) {
    
    return Right(Failure(e.message!));
  }
  }
 

  }



