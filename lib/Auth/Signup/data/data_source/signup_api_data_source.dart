import 'package:dio/dio.dart';
import 'package:e_commerce/Auth/Signup/data/data_source/signup_data_source.dart';
import 'package:e_commerce/Auth/Signup/data/model/register_response/signup_response.dart';
import 'package:e_commerce/Auth/Signup/data/model/signup_request.dart';
import 'package:e_commerce/shared/Errors/app_exceptions.dart';
import 'package:e_commerce/shared/utils/constants.dart';

class SignupApiDataSource implements SignupDataSource {
  @override
  Future <SignupResponse> signup(SignupRequest request)async{
    Dio dio = Dio(
      BaseOptions(
        baseUrl: Constants.baseUrl
        )   
    );
  
    try{
      final response = await dio.post(Constants.registerEndpoint,
      data:  request.toJson()
      );
     


      return SignupResponse.fromJson(response.data);
      
    
    }
      catch(e){
        String ? message;
        if(e is DioException){
            message= "Failed to load data : ${e.response!.data["message"].toString()}" ;
        }
        throw RemoteException(message?? e.toString());


     
      
     
    }
 
  }

}