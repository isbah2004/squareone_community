import 'package:squareone_community/constants/app_exports.dart';

class SupportProvider extends ChangeNotifier {
  bool _loading = false;
  bool get loading => _loading;
  set loading(bool value) {
    _loading = value;
    notifyListeners();
  }

  Future<void> sendMessage(
      {required String title,
      required String message,
      required context}) async {
    loading = true;

        final user= Provider.of<UserProvider>(context,listen: false).user!;
    try {
    
      final response = await Api.post(context: context,url: Url.support, body: {
        'title': title,
        'message': message,
        'userId': user.id,
        'status': 'true',
      });
      // log(response.statusCode.toString());
      // log(response.body.toString());
      if (response.statusCode == 201) {
        Utils.showSuccessFlushbar(
            context: context,
            message: 'Your message has been sent successfully');
      } else if (response.statusCode == 500) {
        Utils.showFailureFlushbar(
            context: context, message: 'An error occurred, please try again');
      } else {
        Utils.showFailureFlushbar(
            context: context, message: response.body);
      }
    } finally {
      loading = false;
      notifyListeners();
    }
  }
}
