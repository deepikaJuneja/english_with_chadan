import 'package:chadanenglish/features/more_details/more_details_widget/purchased_data_fetch.dart';
import 'package:chadanenglish/features/more_details/more_details_widget/purchased_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class PurchaseDataCubit extends Cubit<PurchasedDataState> {
  PurchaseDataCubit() : super(InitialPurchaseDataState());

  void dataPurchased({required String purchaseDoc}) async {
    emit(LoadingPurchaseDataState());
    try {
      var purchaseData = await PurchasedDataFetch.purchaseData(
        purchaseDoc: purchaseDoc,
      );
      emit(LoadedPurchaseDataState(purchasedData: purchaseData));
    } catch (e) {
      emit(ErrorPurchaseDataState(error: "Something went wrong"));
    }
  }
}

