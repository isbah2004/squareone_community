import 'package:squareone_community/constants/app_exports.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  final storage = GetStorage();

  @override
  void initState() {
    super.initState();
    Timer(const Duration(seconds: 2), () {
      PushNotification.requestNotificationPermission();
      if (storage.read('userData') != null) {
        DataStore.userProfile();
        Navigator.pushReplacement(context,
            MaterialPageRoute(builder: (context) => const DashboardScreen()));
      } else {
        Navigator.pushReplacement(context,
            MaterialPageRoute(builder: (context) => const LoginScreen()));
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.surface,
      body: Center(
        child: SvgPicture.asset(
          'assets/svg/logo.svg',
          height: 160,
          colorFilter: const ColorFilter.mode(AppTheme.red, BlendMode.srcIn),
        ),
      ),
    );
  }
}
