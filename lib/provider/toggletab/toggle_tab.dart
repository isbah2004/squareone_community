import 'package:squareone_community/constants/app_exports.dart';

class ToggleTabProvider extends ChangeNotifier {
  bool _discountTab = true;

  bool get discountTab => _discountTab;

  void switchTab(bool value) {
    _discountTab = value;
    notifyListeners();
  }
}
