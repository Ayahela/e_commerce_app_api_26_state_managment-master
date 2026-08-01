import 'package:ecommerce_app_api_26/features/auth/cubit/auth_state.dart';
import 'package:ecommerce_app_api_26/features/auth/data/auth_api/auth_api.dart';
import 'package:ecommerce_app_api_26/features/auth/data/models/response/login_response_model.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AuthCubit extends Cubit<AuthState> {
  AuthCubit():super(AuthInitialState());
  AuthApi authApi=AuthApi();
  Future<void>login({
    required String email,
    required String password,
  })async{
    emit(AuthLoadingState());
    try{
      LoginResponseModel response=await authApi.login(email: email, password: password);
      emit(AuthSuccessState(response));
    }catch(e){
      emit(AuthErrorState(e.toString()));
    }
  }
  Future<void> signup({
    required String name,
    required String email,
    required String password,
  }) async {
    emit(AuthLoadingState());

    try {
      final response = await authApi.signup(
        name,
        email,
        password,
      );

      emit(AuthSignupSuccessState(response));
    } catch (e) {
      emit(AuthErrorState(e.toString()));
    }
  }

}