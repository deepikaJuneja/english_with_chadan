class HomeModel {
  String title;
  String price;
  String imageUrl;
  List<String> courseSyllabus;
  String offerings ;
  String packageName;
  String productId ;

  HomeModel({
    required this.title,
    required this.imageUrl,
    required this.price,
    required this.courseSyllabus,
    required this.offerings,
    required this.packageName,
    required this.productId,

  });

  factory HomeModel.courseFeatures(Map<String, dynamic> data) {
    return HomeModel(
      productId: data["product_id"],
      title: data["tittle"],
      imageUrl: data["image_url"],
      price: data["price"],
      offerings: data["offerings"],
      packageName : data["package_name"],
      courseSyllabus: List<String>.from(data["Course Syllabus"]),
    );
  }
}

