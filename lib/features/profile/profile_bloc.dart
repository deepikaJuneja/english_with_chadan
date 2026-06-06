import 'package:chadanenglish/features/profile/profile_firebase.dart';
import 'package:chadanenglish/features/profile/profile_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ProfileBloc extends Cubit<ProfileState> {
  ProfileBloc() : super(InitialProfileState());

  void profileData() async {
    emit(LoadingProfileState());
    try {
      Map<String, dynamic> data = await ProfileFirebase().profileGet();

      emit(LoadedProfileState(data: data));
    } catch (e) {
      emit(ErrorProfileState(errorMsg: e.toString()));
    }
  }
}
