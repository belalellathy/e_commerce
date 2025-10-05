abstract class LoginLocalDataSource {
  Future<void>savetoken(String token);
  Future <String> gettoken();
}