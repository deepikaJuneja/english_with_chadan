import 'package:chadanenglish/core/constants/exceptions/firebase_auth_exception.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:purchases_flutter/purchases_flutter.dart';
import '../../local_service/shared_pref/user_id_pref.dart';
import 'firebase_data.dart';

class FirebaseAuthMethod {

  // instance
  final FirebaseAuth _firebaseAuth = FirebaseAuth.instance;

  // log in

  Future<dynamic> firebaseLogIn({required String email, required String password}) async {
    try {
      UserCredential userCredential =  await _firebaseAuth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );

      if (userCredential.user != null) {

        String userId = userCredential.user!.uid;
        await Purchases.logIn(userId);
        FirebaseData().userDataUpdate(
          docId: userId,
          email: email,
          password: password,
        );
        UserIdPref.setData(userId: userId);
      }

      return true ;
    } on FirebaseAuthException catch (e) {
      throw FirebaseAuthExceptionClass.fromCode(code: e.code.toString());
    }
  }

  // sign up

  Future<dynamic> firebaseSignUp({required String email, required String password , required String name}) async {
    try {
      UserCredential userCredential =  await _firebaseAuth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
      if (userCredential.user != null) {

        String userId = userCredential.user!.uid;

        await Purchases.logIn(userId);

        FirebaseData().userDataAdd(
          docId: userId,
          name: name,
          email: email,
          password: password,
        );

        UserIdPref.setData(userId: userId);
      }
    } on FirebaseAuthException catch (e) {
      throw FirebaseAuthExceptionClass.fromCode(code: e.code.toString());
    }
  }

  // forgot password
  Future<dynamic> firebaseForget({required String email}) async {
    try {
      await _firebaseAuth.sendPasswordResetEmail(
        email: email,
      );
    } on FirebaseAuthException catch (e) {
      throw FirebaseAuthExceptionClass.fromCode(code: e.code.toString());
    }
  }

}



