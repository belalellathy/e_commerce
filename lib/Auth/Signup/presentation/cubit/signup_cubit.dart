
import 'package:e_commerce/Auth/Signup/data/data_source/localdatasource/signup_local_sharedpref.dart';
import 'package:e_commerce/Auth/Signup/data/data_source/signup_api_data_source.dart';
import 'package:e_commerce/Auth/Signup/data/model/signup_request.dart';
import 'package:e_commerce/Auth/Signup/data/reposatries/signup_repo.dart';
import 'package:e_commerce/Auth/Signup/presentation/cubit/signup_states.dart';

import 'package:flutter_bloc/flutter_bloc.dart';

class SignupCubit extends Cubit<SignupStates> {
  SignupCubit () :super(SignupintitState());
  final SignupRepo signupRepo= SignupRepo(SignupApiDataSource(),SignupLocalSharedpref());
  Future <void> signup (SignupRequest request )async{
   
    emit(SignuploadingState());
   final result = await signupRepo.signup(request);
   result.fold((user) {
     emit(SignupsuccesState());
   }, (failure) {
     emit(SignupErrorState(failure.message));
   });
  }

}