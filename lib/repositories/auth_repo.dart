import 'package:chadanenglish/core/services/remote_service/firebase/firebase_auth_method.dart';


class AuthRepo {
  final FirebaseAuthMethod firebaseAuthMethod = FirebaseAuthMethod();

  Future<void> logIn({required String email, required String password }) async {
    try {
      await firebaseAuthMethod.firebaseLogIn(email: email, password: password, );
    } catch (e) {
      throw e;
    }
  }

  Future<void> register({
    required String email,
    required String password,
    required String name,
  }) async {
    try {
        await firebaseAuthMethod.firebaseSignUp(
        email: email,
        password: password,
          name: name,
      );


    } catch (e) {
      throw e;
    }
  }

  Future<void> forgot({required String email}) async {
    try {
      await firebaseAuthMethod.firebaseForget(email: email);
    } catch (e) {
      throw e;
    }
  }
}

