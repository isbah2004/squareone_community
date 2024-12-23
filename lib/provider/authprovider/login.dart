import 'dart:developer';

import 'package:squareone_community/constants/app_exports.dart';

class LoginProvider with ChangeNotifier {
  bool _loading = false;
  bool get loading => _loading;
  set loading(bool value) {
    _loading = value;
    notifyListeners();
  }
final storage = GetStorage();
  void login({
    required String whatsAppNo,
    required String password,
  }) async {
    loading = true;
    try {
      final Response response = await Api.post(url: Url.login, body: {
        'whatsAppNo': whatsAppNo,
        'password': password,
      });
      if (response.statusCode == 200) {
        log(response.body);
      } else {
        log(response.body.toString());
        log('Failed to load profile');
      }
    } catch (e) {
      log(e.toString());
    } finally {
      loading = false;
    }
  }
}
