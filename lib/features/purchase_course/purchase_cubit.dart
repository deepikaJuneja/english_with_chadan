import 'package:chadanenglish/core/constants/exceptions/purchase_exception.dart';
import 'package:chadanenglish/features/purchase_course/purchase_repo.dart';
import 'package:chadanenglish/features/purchase_course/purchase_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:purchases_flutter/models/package_wrapper.dart';

class PurchaseCubit extends Cubit<PurchaseState> {
  final PurchaseRepo _purchaseRepo = PurchaseRepo();

  PurchaseCubit() : super(PurchaseInitialState());

  void purchaseData(Package package) async {
    emit(PurchaseLoadingState());
    try {
      await _purchaseRepo.purchase(package);
      emit(PurchaseSuccessfulState());
    } on PurchaseException catch (e) {
      emit(PurchaseErrorState(error: e.toString(), errorCode: e.errorCode! ));
    }
  }
}
