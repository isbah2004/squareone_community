import 'package:squareone_community/constants/app_exports.dart';
class ProfileProvider extends ChangeNotifier {

   final storage = GetStorage();
String? _dateOfBirth;
String? get dateOfBirth => _dateOfBirth;
set dateOfBirth(String? value) {
  _dateOfBirth = value;
  notifyListeners();
}

String? _location;
String? get location => _location;
set location(String? value) {
  _location = value;
  notifyListeners();
}

String? _gender;
String? get gender => _gender;
set gender(String? value) {
  _gender = value;
  notifyListeners();
}
  bool _loading = false;
  bool get loading => _loading;
  set loading(bool value) {
    _loading = value;
    notifyListeners();
  }


  // void login({
  //   required context,
  //   required String whatsAppNo,
  //   required String password,
  // }) async {
  //   loading = true;
  //   try {
      
  //     final Response response = await Api.post(url: Url.login, body: {
  //       'whatsAppNo': _phoneCode+whatsAppNo,
  //       'password': password,
  //     });
  //     final String message = jsonDecode(response.body)['message'];

  //     if (response.statusCode == 200) {
  //       Utils.showSuccessFlushbar(context: context, message: message);
  //       final Map<String,dynamic> data = jsonDecode(response.body)['data'];
  //        UserData userData = UserData.fromJson(data);
  //       storage.write('userData', userData.toJson());
  //     } else {
  //       Utils.showFailureFlushbar(context: context, message: message);
  //     }
  //   } catch (e) {
  //     Utils.showFailureFlushbar(
  //         context: context, message: 'An unknown error occurred');

  //   } finally {
  //     loading = false;
  //   }
  // }

}