import 'package:cloud_firestore/cloud_firestore.dart';

class FirebaseData {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;



  Future<Map<String , dynamic>> firebaseDocumentGet({
    required String collectionName,
    required String docName,
  }) async {
  DocumentSnapshot response =   await _firestore
        .collection(collectionName)
        .doc(docName)
        .get();

    return  response.data() as Map<String,dynamic> ;

  }

  // data add user auth ka

  void userDataAdd ({
    required String docId ,
    String? name,
    required String email,
    required String password,
}) async{
    
    await _firestore.collection("users").doc(docId).set({
      "name" : name ,
      "email" : email,
      "password" : password ,
    } , SetOptions(merge: true));
  }

  void userDataUpdate ({
    required String docId ,
    required String email,
    required String password,
  }) async{

    await _firestore.collection("users").doc(docId).update({
      "email" : email,
      "password" : password ,
    });
  }

}

