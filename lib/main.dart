import 'package:squareone_community/constants/app_exports.dart';
import 'package:squareone_community/screens/profileupdate/profile_update_screen.dart';

void main() {
  runApp(MultiProvider(providers: [
    ChangeNotifierProvider(create: (context) => DashboardProviders()),
    ChangeNotifierProvider(create: (context) => SignupProvider()),
    ChangeNotifierProvider(create: (context) => OTPReceiverProvider()),
  ], child: const MyApp()));
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: AppTheme.transparent,
      statusBarIconBrightness: Brightness.light,
      statusBarBrightness: Brightness.light,
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SquareOne Community',
      theme: AppTheme.lightTheme,
      home: const ProfileUpdateScreen(),
    );
  }
}
