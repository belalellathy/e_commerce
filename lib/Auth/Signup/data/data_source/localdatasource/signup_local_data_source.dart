abstract class SignupLocalDataSource {
  Future <String> gettoken();
  Future<void>savetoken(String token);
}