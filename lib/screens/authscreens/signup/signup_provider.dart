import 'package:squareone_community/constants/app_exports.dart';
class SignupProvider with ChangeNotifier {
  String _dob = '';
  String _location = '';
  String _gender = '';

  String get dob => _dob;
  String get location => _location;
  String get gender => _gender;

  void setDob(String dob) {
    _dob = dob;
    notifyListeners();
  }

  void setLocation(String location) {
    _location = location;
    notifyListeners();
  }

  void setGender(String gender) {
    _gender = gender;
    notifyListeners();
  }
}