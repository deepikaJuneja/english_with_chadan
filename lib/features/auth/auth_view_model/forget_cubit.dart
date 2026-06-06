import 'package:chadanenglish/repositories/auth_repo.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'auth_state.dart';

class  ForgetCubit extends Cubit<AuthState> {
  final AuthRepo _authRepo = AuthRepo();

  ForgetCubit() : super(AuthInitialState());

  // log in method

  void forget({required String email}) async {
    emit(AuthLoadingState());
    try {
      await _authRepo.forgot(email: email);
      emit(AuthSuccessfulState());
    } catch (e) {
      emit(AuthErrorState(error: e.toString()));
    }
  }
}

