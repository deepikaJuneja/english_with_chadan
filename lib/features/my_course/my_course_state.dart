abstract class MyCourseState {}

class InitialMyCourseState extends MyCourseState {}
class LoadingMyCourseState extends MyCourseState {}
class LoadedMyCourseState extends MyCourseState {

  List<Map<String,dynamic>> fetchCourse ;
  LoadedMyCourseState({required this.fetchCourse});

}
class ErrorMyCourseState extends MyCourseState {
  String message ;

  ErrorMyCourseState({required this.message});

}


