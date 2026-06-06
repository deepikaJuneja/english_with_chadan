import 'package:cloud_firestore/cloud_firestore.dart';

import '../../core/services/local_service/shared_pref/user_id_pref.dart';

class ProfileFirebase {
  // method firebase get

  FirebaseFirestore firebaseFirestore = FirebaseFirestore.instance;

  Future<Map<String, dynamic>> profileGet() async {
    String? doc = await UserIdPref.getData();

    if (doc != null) {
      DocumentSnapshot documentSnapshot = await firebaseFirestore
          .collection("users")
          .doc(doc)
          .get();
      return documentSnapshot.data() as Map<String, dynamic>;
    }

    return {};
  }


}


