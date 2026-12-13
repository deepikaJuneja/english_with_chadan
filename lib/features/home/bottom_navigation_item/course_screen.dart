import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lottie/lottie.dart';

import '../../../course_videos/buuny_videos.dart';
import '../../my_course/my_course_cubit/my_course_cubit.dart';
import '../../my_course/my_course_state.dart';

class CourseScreen extends StatefulWidget {
  const CourseScreen({super.key});

  @override
  State<CourseScreen> createState() => _CourseScreenState();
}

class _CourseScreenState extends State<CourseScreen> {
  @override
  void initState() {
    super.initState();
    BlocProvider.of<MyCourseCubit>(context).courseDataGet();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: Colors.yellow,
        centerTitle: true,
        title: Text(
          "English With Chandan",
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),
      ),
      body: BlocBuilder<MyCourseCubit, MyCourseState>(
        builder: (context, state) {
          if (state is LoadingMyCourseState) {
            return Center(
              child: AlertDialog(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
                content: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const SizedBox(height: 10),
                    const CircularProgressIndicator(),
                    const SizedBox(height: 20),
                    const Text(
                      "Fetching your course",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                      ),
                    ),
                    const SizedBox(height: 10),
                    const Text(
                      "Please Wait for your course",
                      textAlign: TextAlign.center,
                      style: TextStyle(color: Colors.grey),
                    ),
                  ],
                ),
              ),
            );
          }
          if (state is LoadedMyCourseState) {
            var data = state.fetchCourse;

            if (data[0]["isEmpty"] == "Ashu") {
              return Column(
                mainAxisAlignment: .start,
                children: [
                  SizedBox(height: 100),
                  Container(
                    height: 400,
                    width: double.infinity,
                    child: Lottie.asset(
                      "aesstes/Learning.json",
                      height: 400,
                      fit: BoxFit.fill,
                    ),
                  ),

                  Text(
                    "No Course Available",
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
                  ),
                ],
              );
            } else {
              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 5),
                child: ListView.builder(
                  itemCount: data.length,
                  itemBuilder: (context, index) {
                    return Card(
                      child: ListTile(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) =>
                                  BuunyVideos(docId: data[index]["product_id"]),
                            ),
                          );
                        },
                        leading: ClipRRect(
                          borderRadius: BorderRadius.circular(5),
                          child: Image.network(
                            data[index]["image_url"],
                            width: 90,
                          ),
                        ),

                        title: Text(
                          data[index]["tittle"],
                          style: TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        subtitle: Text(
                          "author : Chandan sir",
                          style: TextStyle(fontSize: 15, color: Colors.grey),
                        ),
                      ),
                    );
                  },
                ),
              );
            }
          }
          if (state is ErrorMyCourseState) {
            return Text(
              state.message,
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            );
          }

          return SizedBox();
        },
      ),
    );
  }
}

 