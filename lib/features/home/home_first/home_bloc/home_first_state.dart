 import 'package:chadanenglish/features/home/home_first/home_bloc/model_home.dart';

abstract class HomeState {}

 class InitialHomeState extends HomeState {}
 class LoadingHomeState extends HomeState {}
 class LoadedHomeState extends HomeState {
  List<HomeModel> data ;
  LoadedHomeState({required this.data});
 }
 class ErrorHomeState extends HomeState {
  String error ;
  ErrorHomeState({required this.error});
 }

