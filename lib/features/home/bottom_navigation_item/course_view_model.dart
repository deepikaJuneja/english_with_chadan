import 'package:cloud_firestore/cloud_firestore.dart';

import '../../../core/services/local_service/shared_pref/user_id_pref.dart';

class CourseViewModel {
  // Cache list (static so it stays available)
  static List<Map<String, dynamic>> fetchCourse = [];

  // Get purchased course doc ids from user subcollection
  static Future<List<String>> fetchDataWithCondition() async {
    List<String> fetchData = [];
    FirebaseFirestore firestore = FirebaseFirestore.instance;
    String? data = await UserIdPref.getData();

    CollectionReference userTransactionsData = firestore
        .collection("users")
        .doc(data)
        .collection("purchasedCourses");

    Query query = userTransactionsData.where('success', isEqualTo: true);

    QuerySnapshot querySnapshot = await query
        .orderBy("purchaseTime", descending: true)
        .get();

    for (var doc in querySnapshot.docs) {
      fetchData.add(doc.id);
    }

    // Remove duplicate doc ids if any
    return fetchData.toSet().toList();
  }

  // First time load / normal screen open
  // If cache available, return cache (NO Firestore reads)
  static Future<List<Map<String, dynamic>>> fetchDataCourse() async {
    if (fetchCourse.isNotEmpty) {
      return fetchCourse;
    }

    // First time only -> fetch from Firestore
    return await refreshDataCourse();
  }

  // Force refresh after purchase
  static Future<List<Map<String, dynamic>>> refreshDataCourse() async {
    FirebaseFirestore firestore = FirebaseFirestore.instance;

    List<String> data = await fetchDataWithCondition();

    List<Map<String, dynamic>> tempCourses = [];
    Set<String> addedDocIds = {};

    for (var doc in data) {
      // Safety check for duplicate ids
      if (addedDocIds.contains(doc)) continue;

      DocumentSnapshot documentSnapshot = await firestore
          .collection("course_raw")
          .doc(doc)
          .get();

      if (documentSnapshot.exists && documentSnapshot.data() != null) {
        Map<String, dynamic> courseData =
            documentSnapshot.data() as Map<String, dynamic>;

        // Add Firestore doc id for unique reference
        courseData["doc_id"] = doc;

        tempCourses.add(courseData);
        addedDocIds.add(doc);
      }
    }

    // Replace cache completely (IMPORTANT)
    fetchCourse = tempCourses;

    if (fetchCourse.isEmpty) {
      fetchCourse = [
        {"isEmpty": "Ashu"},
      ];
      return fetchCourse;
    }

    return fetchCourse;
  }
}

