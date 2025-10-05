abstract class AppExceptions implements Exception {
  String ? message;
}
 class RemoteException extends AppExceptions{
  String ? message;
  RemoteException(this.message);
 }
 class LocalException extends AppExceptions{
  String ? message;
  LocalException(this.message);
 }