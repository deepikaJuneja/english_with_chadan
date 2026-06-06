abstract class ProfileState {}

class InitialProfileState extends ProfileState {}

class LoadingProfileState extends ProfileState {}

class LoadedProfileState extends ProfileState {
  Map<String, dynamic> data;
  LoadedProfileState({required this.data});
}

class ErrorProfileState extends ProfileState {
  String errorMsg;
  ErrorProfileState({required this.errorMsg});
}
