import 'app_exports.dart';

class Utils {
  static void handleFocusChange(
      BuildContext context, FocusNode focusNode, String fieldName) {
    focusNode.addListener(() {
      if (!focusNode.hasFocus) {
        // Perform validation or any other action when the focus is lost
        if (fieldName == 'email') {
          // Validate email
          final email = (focusNode.context as Element).widget.toString();
          if (!isEmailValid(email)) {
            showFailureFlushbar(context, 'Invalid email address');
          }
        } else if (fieldName == 'password') {
          // Validate password
          final password = (focusNode.context as Element).widget.toString();
          if (!isPasswordValid(password)) {
            showFailureFlushbar(
                context, 'Password must be at least 8 characters long');
          }
        }
      }
    });
  }

  static void fieldFocusChange(BuildContext context, FocusNode currentFocus,
      FocusNode nextFocus, String currentFieldName) {
    handleFocusChange(context, currentFocus, currentFieldName);
    currentFocus.unfocus();
    FocusScope.of(context).requestFocus(nextFocus);
  }

  static bool isEmailValid(String email) {
    final RegExp regex = RegExp(r'^[^@]+@[^@]+\.[^@]+');
    return regex.hasMatch(email);
  }

  static bool isPasswordValid(String password) {
    return password.length >= 8;
  }

  static void showSuccessFlushbar(BuildContext context, String message) {
    Flushbar(
      message: message,
      backgroundColor: Theme.of(context).colorScheme.primary,
      duration: const Duration(seconds: 3),
    ).show(context);
  }

  static void showFailureFlushbar(BuildContext context, String message) {
    Flushbar(
      message: message,
      backgroundColor: Theme.of(context).colorScheme.error,
      duration: const Duration(seconds: 3),
    ).show(context);
  }

  static void showNeutralFlushbar(BuildContext context, String message) {
    Flushbar(
      message: message,
      backgroundColor: Theme.of(context).colorScheme.secondary,
      duration: const Duration(seconds: 3),
    ).show(context);
  }
}
