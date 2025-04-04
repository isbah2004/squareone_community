import 'dart:developer';

import 'package:squareone_community/constants/app_exports.dart';
import 'package:squareone_community/models/signup.dart';

class SignUpProvider with ChangeNotifier {
  String _phoneCode = '+92';
  String get phoneCode => _phoneCode;
  set phoneCode(String value) {
    _phoneCode = value;
    notifyListeners();
  }

  bool _loading = false;
  bool get loading => _loading;
  set loading(bool value) {
    _loading = value;
    notifyListeners();
  }

  String _dateOfBirth = '';
  String get dateOfBirth => _dateOfBirth;
  set dateOfBirth(String value) {
    _dateOfBirth = value;
    notifyListeners();
  }

  String _gender = 'male';
  String get gender => _gender;
  set gender(String value) {
    _gender = value;
    notifyListeners();
  }

  String _location = 'Airport';
  String get location => _location;
  set location(String value) {
    _location = value;
    notifyListeners();
  }

  void register({
    required context,
    required String fullName,
    required String whatsAppNo,
    required String password,
  }) async {
     final loginProvider = Provider.of<LoginProvider>(context,listen: false);
    loading = true;
    SignupModel userData = SignupModel(
        profileImage: '',
        fullName: fullName,
        whatsAppNo: _phoneCode + whatsAppNo,
        password: password,
        dateOfBirth: dateOfBirth,
        location: location,
        gender: gender);

    try {
      final Response response = await Api.post(
          context: context, url: Url.signUp, body: userData.toJson());

      final String message = jsonDecode(response.body)['message'];
loginProvider.login(context: context, whatsAppNo: whatsAppNo, password: password);
      log('${response.statusCode}: $message');
      if (response.statusCode == 201) {
        Utils.showSuccessFlushbar(context: context, message: message);
      } else {
        Utils.showFailureFlushbar(context: context, message: message);
      }
    } catch (e) {
      log(e.toString());
      Utils.showFailureFlushbar(
          context: context, message: 'An unexpected error occurred');
    } finally {
      loading = false;
    }
  }
}
