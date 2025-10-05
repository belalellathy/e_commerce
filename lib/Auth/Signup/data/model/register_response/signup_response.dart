import 'user_signup.dart';

class SignupResponse {
  final String message;
  final User user;
  final String token;

  const SignupResponse({ required this.message,required this.user,required this.token});

  factory SignupResponse.fromJson(Map<String, dynamic> json) {
    return SignupResponse(
      message: json['message'] as String,
      user: User.fromJson(json['user'] as Map<String, dynamic>),
      token: json['token'] as String,
    );
  }
}
