import 'package:squareone_community/constants/app_exports.dart';

class UserProvider with ChangeNotifier {
  UserData? _user;
  final GetStorage _storage = GetStorage();

  UserData? get user => _user;

  
UserProvider() {
  _storage.listenKey('userData', (value) {
    if (value != null) {
    _user = UserData.fromJson(value);
    } else {
    _user = null;
    }
    notifyListeners();
  });
  }

  UserData loadUser() {
  final userData = _storage.read('userData');
  if (userData != null) {
    _user = UserData.fromJson(userData);
  }
  notifyListeners();
  return _user!;
  }

  // Update user data
  void updateUser({required UserData newUser}) async {
  _user = newUser;
  await _storage.write('userData', newUser.toJson());
  notifyListeners(); 
  }

  void clearUser() {
  _user = null;
  _storage.remove('userData');
  notifyListeners();
  }
}