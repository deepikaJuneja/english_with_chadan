import 'package:purchases_flutter/purchases_flutter.dart';

class PurchaseService {

   Future<dynamic> purchasePackage(Package package) async {
    try {
      PurchaseParams purchasePramas = PurchaseParams.package(package);
      await Purchases.purchase(purchasePramas);
    } catch (e) {

    }
  }


}
