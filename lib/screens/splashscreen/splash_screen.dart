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
    WidgetsBinding.instance.addPostFrameCallback(
      (_) {
        PushNotification.requestNotificationPermission();
        if (storage.read('userData') != null) {
          Provider.of<UserProvider>(context, listen: false).loadUser();
          Provider.of<DealProvider>(context, listen: false)
              .fetchAllBrands(context: context);
          Provider.of<EventProvider>(context, listen: false)
              .fetchAllEvents(context: context);
          Timer(Duration(seconds: 2), () {
            Navigator.pushReplacement(
                context,
                MaterialPageRoute(
                    builder: (context) => const DashboardScreen()));
          });
        } else {
          Navigator.pushReplacement(context,
              MaterialPageRoute(builder: (context) => const LoginScreen()));
        }
      },
    );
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
