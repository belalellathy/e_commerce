import 'package:e_commerce/Auth/Signup/data/data_source/localdatasource/signup_local_data_source.dart';
import 'package:e_commerce/shared/Errors/app_exceptions.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SignupLocalSharedpref implements SignupLocalDataSource {
  @override
  Future<String> gettoken()async {
   try{ SharedPreferences sharedPreferences= await SharedPreferences.getInstance();
  return sharedPreferences.getString('tokensignup')!;}
  catch(e){
      throw LocalException(e.toString());
  }
  }

  @override
  Future<void> savetoken(String token)async{
    try{ SharedPreferences sharedPreferences= await SharedPreferences.getInstance();
    sharedPreferences.setString('tokensignup', token);}
    catch (e){
      throw LocalException(e.toString());
    }
   
  }
}