import 'package:cloud_firestore/cloud_firestore.dart';

class FetchCoursePremium {


  Future<Map<String, dynamic>> fetchDataCourse({required String id}) async {
    FirebaseFirestore firestore = FirebaseFirestore.instance;
    DocumentSnapshot documentSnapshot = await firestore
        .collection("course_premiun")
        .doc(id)
        .get();
    var data = documentSnapshot.data() as Map<String, dynamic>;
    return data;
  }


}
 