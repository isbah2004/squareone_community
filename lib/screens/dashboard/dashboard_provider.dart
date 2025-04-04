import 'package:squareone_community/constants/app_exports.dart';

class DashboardProviders extends ChangeNotifier {
  int _selectedIndex = 0;
  int get selectedIndex => _selectedIndex;
  void changeIndex(int index) {
    _selectedIndex = index;
    notifyListeners();
  }

  List<DotNavigationBarItem> bottomBarItem = [
    DotNavigationBarItem(
      icon: const Icon(
        Icons.discount,
        size: 22,
      ),
      selectedColor: AppTheme.red,
    ),
    DotNavigationBarItem(
      icon: const Icon(
        Icons.local_pizza,
        size: 22,
      ),
      selectedColor: AppTheme.red,
    ),
    DotNavigationBarItem(
      icon: const Icon(
        Icons.local_activity,
        size: 22,
      ),
      selectedColor: AppTheme.red,
    ),
    DotNavigationBarItem(
      icon: const Icon(
        Icons.support_agent,
        size: 22,
      ),
      selectedColor: AppTheme.red,
    ),
    DotNavigationBarItem(
      icon: const Icon(
        Icons.person,
        size: 22,
      ),
      selectedColor: AppTheme.red,
    ),
  ];
  final List<Widget> dashboardTabs = [
    const DiscountTab(),
    const FoodDiscountTab(),
    const EventsTab(),
    const SupportTab(),
    const ProfileTab(),
  ];
}
