import 'package:shared_preferences/shared_preferences.dart';

class UserIdPref {

  static Future<SharedPreferences> sharedInstance () async{
    return await SharedPreferences.getInstance();
  }

  // set userID
  static  void  setData ({required String userId}) async{
    var prefs = await sharedInstance() ;
    await prefs.setString('UserId', userId);
  }

  // get userID
  static Future<String?> getData () async{
    var prefs = await sharedInstance() ;
     return  prefs.getString('UserId');
  }


}

