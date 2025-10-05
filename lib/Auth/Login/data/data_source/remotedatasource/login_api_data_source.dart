import 'package:e_commerce/Auth/Login/data/data_source/remotedatasource/login_data_source.dart';
import 'package:e_commerce/Auth/Login/data/models/login_request.dart';
import 'package:e_commerce/Auth/Login/data/models/login_response/login_response.dart';
import 'package:dio/dio.dart';
import 'package:e_commerce/shared/Errors/app_exceptions.dart';
import 'package:e_commerce/shared/utils/constants.dart';


class LoginApiDataSource implements LoginDataSource {
   
    String ?errorMessage;
  @override

   Future<LoginResponse> login(LoginRequest request) async {
 final Dio dio = Dio(
    BaseOptions(
      baseUrl: Constants.baseUrl,
        
    ),
  );
  try{
    final response = await dio.post(Constants.loginEndpoint, 
    data: request.toJson());
   
      return LoginResponse.fromJson(response.data);
  } 
   catch(e){
    if(e is DioException){
      errorMessage = 'Failed to load login: ${e.response!.data["message"].toString()}';
    }
    throw RemoteException(errorMessage ?? e.toString());
    }
  }
}
