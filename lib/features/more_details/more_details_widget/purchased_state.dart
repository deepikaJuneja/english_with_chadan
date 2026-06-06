 abstract class PurchasedDataState {}

 class InitialPurchaseDataState extends PurchasedDataState {}
 class LoadingPurchaseDataState extends PurchasedDataState {

 }
 class LoadedPurchaseDataState extends PurchasedDataState {
  Map<String , dynamic> purchasedData ;
  LoadedPurchaseDataState({required this.purchasedData});
 }
 class ErrorPurchaseDataState extends PurchasedDataState {
  String error ;
  ErrorPurchaseDataState({required this.error});
 }

 