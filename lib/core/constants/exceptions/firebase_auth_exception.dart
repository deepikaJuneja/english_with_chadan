import 'package:chadanenglish/core/constants/exceptions/app_exception.dart';

class FirebaseAuthExceptionClass extends AppException    {
  const FirebaseAuthExceptionClass({required super.message});

  factory FirebaseAuthExceptionClass.fromCode({required String code}) {
    switch (code) {
      case 'user-not-found':
        return const FirebaseAuthExceptionClass(
          message: "No user not found for that email.",
        );
      case "wrong-password":
        return const FirebaseAuthExceptionClass(message: "wrong-password.");
      case "network-request-failed":
        return const FirebaseAuthExceptionClass(message: "No Internet Connection.");
      case "email-already-in-use":
        return const FirebaseAuthExceptionClass(
          message: "This email already exists.",
        );
      case "invalid-email":
        return const FirebaseAuthExceptionClass(
          message: "Please enter a valid email.",
        );
      default:
        return const FirebaseAuthExceptionClass(message: "Something Went Wrong");
    }
  }
}

