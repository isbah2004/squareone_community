import 'package:squareone_community/constants/app_exports.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  DashboardScreenState createState() => DashboardScreenState();
}

class DashboardScreenState extends State<DashboardScreen> {
  int _selectedIndex = 0;

 

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_selectedIndex],
      bottomNavigationBar: DotNavigationBar(
          backgroundColor: Theme.of(context).colorScheme.surface,
          paddingR: EdgeInsets.only(
              bottom: context.height * 0.005, top: context.height * 0.005),
          margin: EdgeInsets.zero,
          marginR: EdgeInsets.only(
              left: context.width * 0.1, right: context.width * 0.1),
          dotIndicatorColor: AppTheme.red,
          selectedItemColor: AppTheme.red,
          unselectedItemColor: Colors.grey,
          boxShadow: [
            BoxShadow(
                color: Colors.black.withOpacity(0.1),
                spreadRadius: 2,
                offset: const Offset(3, 5),
                blurRadius: 6),
          ],
          currentIndex: _selectedIndex,
          onTap: (index) {
            setState(() {
              _selectedIndex = index;
            });
          },
          items: DashboardConstants.bottomBarItem),
    );
  }
}
