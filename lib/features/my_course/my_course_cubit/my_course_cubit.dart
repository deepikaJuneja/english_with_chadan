import 'package:chadanenglish/features/my_course/my_course_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../home/bottom_navigation_item/course_view_model.dart';

class MyCourseCubit extends Cubit<MyCourseState> {
  MyCourseCubit() : super(InitialMyCourseState());

  void courseDataGet() async {
    try {
      emit(LoadingMyCourseState());

      List<Map<String, dynamic>> data = await CourseViewModel.fetchDataCourse();

      emit(LoadedMyCourseState(fetchCourse: data));
    } catch (e) {
      emit(ErrorMyCourseState(message: "Something Went Wrong"));
    }
  }

  void refreshDataGet() async {
    try {
      emit(LoadingMyCourseState());

      List<Map<String, dynamic>> data =
          await CourseViewModel.refreshDataCourse();

      emit(LoadedMyCourseState(fetchCourse: data));
    } catch (e) {
      emit(ErrorMyCourseState(message: "Something Went Wrong"));
    }
  }
}
