import 'package:chadanenglish/repositories/home_images_repo.dart';

class FirstItemViewModel {
  static final HomeImagesRepo _homeImagesRepo = HomeImagesRepo();
  static Future<Map<String, dynamic>> homeImagesData() async {
    return await  _homeImagesRepo.homeImagesData() ;
  }
}




