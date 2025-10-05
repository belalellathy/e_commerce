
import 'user_login.dart';

class LoginResponse {
  final String message;
  final User user;
  final String token;

  const LoginResponse({required this.message,required this.user, required this.token});

  factory LoginResponse.fromJson(Map<String, dynamic> json) => LoginResponse(
    message: json['message'] as String,
    user:  User.fromJson(json['user'] as Map<String, dynamic>),
    token: json['token'] as String,
  );

  
}
