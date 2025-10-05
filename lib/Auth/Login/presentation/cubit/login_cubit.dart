
import 'package:e_commerce/Auth/Login/data/data_source/Localdatasource/login_sharedpref_data_source.dart';
import 'package:e_commerce/Auth/Login/data/data_source/remotedatasource/login_api_data_source.dart';
import 'package:e_commerce/Auth/Login/data/models/login_request.dart';
import 'package:e_commerce/Auth/Login/data/repositories/login_repo.dart';

import 'package:e_commerce/Auth/Login/presentation/cubit/login_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class LoginCubit extends Cubit<LoginState> {
  final LoginRepo loginRepo=LoginRepo(LoginApiDataSource(),LoginSharedprefDataSource());
  LoginCubit() : super(LoginInitial());



  Future<void> login(String email, String password) async {
    final request = LoginRequest(email: email, password: password);

    emit(LoginLoading());
    final result = await loginRepo.login(request);
    result.fold((user) {
      emit(LoginSuccess());
    }, (failure) {
      emit(LoginError(failure.message));
    });
  }

  }
