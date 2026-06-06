import 'package:chadanenglish/core/constants/exceptions/app_exception.dart';
import 'package:flutter/services.dart';
import 'package:purchases_flutter/errors.dart';

class PurchaseException extends AppException{

  PurchaseException({required super.message , required super.errorCode});

  factory PurchaseException.fromCode({ required PlatformException e}){
    var errorCode = PurchasesErrorHelper.getErrorCode(e);

    if(errorCode == PurchasesErrorCode.purchaseCancelledError){
      return PurchaseException(message: "user ne back dabaya yha cancel kiya" , errorCode: PurchasesErrorCode.purchaseCancelledError);
    }

    else if(errorCode == PurchasesErrorCode.purchaseInvalidError){
      return PurchaseException(message: "payment decline card issue " , errorCode: PurchasesErrorCode.purchaseInvalidError);

    }
    else if(errorCode == PurchasesErrorCode.storeProblemError){
      return PurchaseException(message: "google play store ki problem" , errorCode: PurchasesErrorCode.storeProblemError);

    }
    else if(errorCode == PurchasesErrorCode.purchaseNotAllowedError){
      return PurchaseException(message: "purchase decline" , errorCode: PurchasesErrorCode.purchaseNotAllowedError);
    }
    else {
      return PurchaseException(message: "something went wrong" , errorCode: PurchasesErrorCode.unknownError);
    }

  }
}

