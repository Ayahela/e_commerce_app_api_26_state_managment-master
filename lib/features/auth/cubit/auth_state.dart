import 'package:ecommerce_app_api_26/features/auth/data/models/response/login_response_model.dart';

import '../data/models/response/signup_response_model.dart';

abstract class AuthState {}
class AuthInitialState extends AuthState{}
class AuthLoadingState extends AuthState{}
class AuthSuccessState extends AuthState{
  final LoginResponseModel response;

  AuthSuccessState(this.response);
}
class AuthErrorState extends AuthState{
  final String message;

  AuthErrorState(this.message);
}
class AuthSignupSuccessState extends AuthState {
  final SignupResponseModel response;

  AuthSignupSuccessState(this.response);
}
class AuthSignupErrorState extends AuthState{
  final String message;

  AuthSignupErrorState(this.message);
}