// import 'package:chadanenglish/core/constants/app_strings/home_strings.dart';
// import 'package:chadanenglish/features/home/home_widget/shimmer.dart';
// import 'package:chadanenglish/features/more_details/more_details_view.dart';
//
// import 'package:flutter/material.dart';
// import 'package:cached_network_image/cached_network_image.dart';
//
// class CourseImageWidget extends StatelessWidget {
//   const CourseImageWidget({super.key, required this.imageUrls});
//   final Map<String, dynamic> imageUrls;
//   @override
//   Widget build(BuildContext context) {
//     return SingleChildScrollView(
//       child: Column(
//         children: [
//           SizedBox(height: 20),
//           cacheDataGet(
//             tag: "0",
//             url: imageUrls['first_url'],
//             text: HomeStrings.courseBasicToAdvanceString,
//           ),
//           SizedBox(height: 10),
//           cacheDataGet(
//             tag: "1",
//             url: imageUrls['second_url'],
//             text: HomeStrings.courseAdvanceString,
//           ),
//           SizedBox(height: 10),
//           cacheDataGet(
//             tag: "2",
//             url: imageUrls['third_url'],
//             text: HomeStrings.courseVocabString,
//           ),
//           SizedBox(height: 20),
//         ],
//       ),
//     );
//   }
//
//   Widget cacheDataGet({required String url, required String text , required String tag}) {
//     return CachedNetworkImage(
//       imageUrl: url,
//
//       placeholder: (context, placholder) {
//         return ShimmerView();
//       },
//       imageBuilder: (context, imageProvider) {
//         return Column(
//           crossAxisAlignment: .start,
//           children: [
//             Text(
//               text,
//               style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//             ),
//             SizedBox(height: 10),
//             InkWell(
//               onTap: () {
//                 Navigator.push(
//                   context,
//                   MaterialPageRoute(
//                     builder: (context) => MoreDetailsScreen(
//                       price: ,
//                       imageUrl:  url,
//                     ),
//                   ),
//                 );
//               },
//               child: ClipRRect(
//                 borderRadius: BorderRadiusGeometry.circular(20),
//                 child: Image(
//                   image: imageProvider,
//                   width: double.infinity,
//                   fit: BoxFit.fill,
//                 ),
//               ),
//             ),
//             SizedBox(height: 10),
//             InkWell(
//               onTap: () {},
//               child: Row(
//                 mainAxisAlignment: .end,
//                 children: [
//                   Text(
//                     HomeStrings.moreDetailsRowString,
//                     style: TextStyle(color: Colors.black),
//                   ),
//
//                   Icon(Icons.arrow_forward),
//                 ],
//               ),
//             ),
//           ],
//         );
//       },
//     );
//   }
// }

