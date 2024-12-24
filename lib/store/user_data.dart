import 'package:get_storage/get_storage.dart';
import 'package:squareone_community/models/auth/signup.dart';


class DataStore {
  static GetStorage storage = GetStorage();

 static UserData? userProfile;


 static void loadUserProfile() {
    final userData = storage.read('userData');
    if (userData != null) {
      userProfile = UserData.fromJson(userData);
    }
  }


}