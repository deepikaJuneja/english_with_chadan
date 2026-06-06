import 'package:purchases_flutter/errors.dart';

class AppException implements Exception {
  final String message;

   final PurchasesErrorCode? errorCode;
  const AppException({required this.message ,  this.errorCode});

  String toString() {
    return message;
  }
}
