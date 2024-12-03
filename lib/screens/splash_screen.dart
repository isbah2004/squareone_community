import 'package:squareone_community/constants/app_exports.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.surface,
      body: Center(
        child: Image.asset(
          'assets/images/one group lpogo2.png',
          height: 150,
        ),
      ),
    );
  }
}
