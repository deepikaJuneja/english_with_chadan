import 'package:chadanenglish/repositories/auth_repo.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  final AuthRepo _authRepo = AuthRepo();

  AuthCubit() : super(AuthInitialState());

  // log in method

  void logIn({required String email, required String password }) async {
    emit(AuthLoadingState());
    try {
      await _authRepo.logIn(email: email, password: password);
      emit(AuthSuccessfulState());
    } catch (e) {
      emit(AuthErrorState(error: e.toString()));
    }
  }

  // sign up method

  void signUp({required String email, required String password , required String name}) async {
    emit(AuthLoadingState());
    try {

      await _authRepo.register(email: email, password: password , name: name);

      emit(AuthSuccessfulState());
    } catch (e) {
      emit(AuthErrorState(error: e.toString()));
    }
  }

}

