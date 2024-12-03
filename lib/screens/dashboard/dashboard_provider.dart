import 'package:squareone_community/constants/app_exports.dart';

class DashboardConstants extends ChangeNotifier{
  List<DotNavigationBarItem> bottomBarItem = [
    DotNavigationBarItem(
      icon: const Icon(Icons.discount),
      selectedColor: AppTheme.red,
    ),
    DotNavigationBarItem(
      icon: const Icon(Icons.local_pizza),
      selectedColor: AppTheme.red,
    ),
    DotNavigationBarItem(
      icon: const Icon(Icons.local_activity),
      selectedColor: AppTheme.red,
    ),
    DotNavigationBarItem(
      icon: const Icon(Icons.support_agent),
      selectedColor: AppTheme.red,
    ),
    DotNavigationBarItem(
      icon: const Icon(Icons.person),
      selectedColor: AppTheme.red,
    ),
  ];
   final List<Widget> dashboardTabs = [
    const DiscountTab(),
    const FoodTab(),
    const EventsTab(),
    const SupportTab(),
    const ProfileTab(),
  ];
}