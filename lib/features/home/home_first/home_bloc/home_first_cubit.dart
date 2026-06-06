import 'package:chadanenglish/features/home/home_first/home_bloc/home_first_state.dart';
import 'package:chadanenglish/features/home/home_first/home_bloc/model_home.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomeFirstCubit extends Cubit<HomeState> {
  HomeFirstCubit() : super(InitialHomeState());
  List<HomeModel> homeModelList = [];

  void courseDataFetch() async {
     if(homeModelList.isNotEmpty){
       emit(LoadedHomeState(data: homeModelList));
       return;
     }
    emit(LoadingHomeState());
    try {
      FirebaseFirestore instance = FirebaseFirestore.instance;

      QuerySnapshot querySnapshot = await instance
          .collection("course_raw")
          .get();

      for (var doc in querySnapshot.docs) {
        var data = HomeModel.courseFeatures(doc.data() as Map<String, dynamic>);

        homeModelList.add(data);
      }

      emit(LoadedHomeState(data: homeModelList));
    } catch (e) {
      emit(ErrorHomeState(error: e.toString()));
    }
  }
}

