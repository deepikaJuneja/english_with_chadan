import 'package:chadanenglish/core/services/remote_service/purchase_service.dart';
import 'package:flutter/services.dart';
import 'package:purchases_flutter/purchases_flutter.dart';

import '../../core/constants/exceptions/purchase_exception.dart';

class PurchaseRepo {
  final PurchaseService purchaseService = PurchaseService();

  Future<dynamic> purchase(Package package) async {
    try {
      PurchaseParams purchasePramas = PurchaseParams.package(package);
      await Purchases.purchase(purchasePramas);
    } on PlatformException catch (e) {
      throw PurchaseException.fromCode(e: e);
    }


  }


}

