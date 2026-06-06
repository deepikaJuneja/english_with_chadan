import 'package:cloud_firestore/cloud_firestore.dart';
import '../../../core/services/local_service/shared_pref/user_id_pref.dart';



class PurchasedDataFetch {
  static Future<Map<String, dynamic>> purchaseData ({
    required String purchaseDoc,
  }) async {
    FirebaseFirestore firestore = FirebaseFirestore.instance;
    String? data = await UserIdPref.getData();

    DocumentSnapshot documentSnapshot = await firestore
        .collection("users")
        .doc(data)
        .collection("purchasedCourses")
        .doc(purchaseDoc)
        .get();

    if(documentSnapshot.exists){
      return documentSnapshot.data() as Map<String, dynamic>;
    }
     else {
       return {};
    }

  }
}



