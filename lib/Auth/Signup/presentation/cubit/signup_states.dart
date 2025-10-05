abstract class SignupStates {}
class SignupintitState extends SignupStates{}
class SignuploadingState extends SignupStates{}
class SignupsuccesState extends SignupStates{}
class SignupErrorState extends SignupStates{
  String error;
  SignupErrorState( this .error);
}