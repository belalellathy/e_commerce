import 'package:e_commerce/Auth/Login/data/data_source/Localdatasource/login_local_data_source.dart';
import 'package:e_commerce/shared/Errors/app_exceptions.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LoginSharedprefDataSource implements LoginLocalDataSource {
  @override
  Future<String> gettoken() async{
    try
     {final SharedPreferences sharedPreferences= await SharedPreferences.getInstance();
     return  sharedPreferences.getString('token')!;}
     catch(e){
      throw LocalException(e.toString());
     }
 

    
  }

  @override
  Future<void> savetoken(String token) async {
    try{
    final SharedPreferences sharedPreferences= await SharedPreferences.getInstance();
    sharedPreferences.setString('token',token );}
    catch (e){
      throw LocalException(e.toString());
    }
    
  }
}