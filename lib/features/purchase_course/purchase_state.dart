
import 'package:purchases_flutter/errors.dart';

abstract class PurchaseState {}

class PurchaseInitialState extends PurchaseState {}

class PurchaseLoadingState extends PurchaseState {}

class PurchaseSuccessfulState extends PurchaseState {}

class PurchaseErrorState extends PurchaseState {
  String error ;
   PurchasesErrorCode errorCode ;
  PurchaseErrorState({required this.error , required this.errorCode });
}

