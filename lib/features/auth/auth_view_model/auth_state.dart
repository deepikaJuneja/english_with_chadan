abstract class AuthState {}

class AuthInitialState extends AuthState {}

class AuthLoadingState extends AuthState {}

class AuthSuccessfulState extends AuthState {}

class AuthErrorState extends AuthState {
  String error ;
  AuthErrorState({required this.error});
}

