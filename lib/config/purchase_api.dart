import 'package:purchases_flutter/purchases_flutter.dart';

class PurchaseApi {


  static const _apiKey = "goog_omwZZUFEhzhqOzoKlGdbikTvoku" ;

  static Future<void> initPlatformState () async {
    await Purchases.setLogLevel(LogLevel.debug);
    await Purchases.configure(PurchasesConfiguration(_apiKey));
  }


  static Future<Offering> getOffer ({required String offer}) async {
    final offerings = await Purchases.getOfferings();
    final offering = offerings.all[offer];
    return offering! ;
  }

}

