import 'package:chadanenglish/core/services/remote_service/firebase/firebase_data.dart';

class HomeImagesRepo {
  final FirebaseData firebaseData = FirebaseData();

  Future<Map<String, dynamic>> homeImagesData() async {
    return await firebaseData.firebaseDocumentGet(
      collectionName: "banners",
      docName: "EP4bOuCbPzKsm8ua3STl",
    );
  }
}

