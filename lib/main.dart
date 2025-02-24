import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:get/get.dart';
import 'package:squareone_community/constants/app_exports.dart';
import 'package:squareone_community/provider/eventprovider/event_detail.dart';
import 'package:squareone_community/provider/notificationprovider/notification.dart';
import 'package:squareone_community/provider/themeprovider/theme_provider.dart';
import 'package:squareone_community/services/connectivity.dart';

@pragma('vm:entry-point')
final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();
Future<void> firebaseBackgroundHandler(RemoteMessage message) async {
  Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
}

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  FirebaseMessaging.onBackgroundMessage(firebaseBackgroundHandler);
  await GetStorage.init();
  Get.put<InternetController>(InternetController(), permanent: true);
  runApp(MultiProvider(providers: [
    ChangeNotifierProvider(create: (context) => DashboardProviders()),
    ChangeNotifierProvider(create: (context) => ResetPasswordProvider()),
    ChangeNotifierProvider(create: (context) => ToggleTabProvider()),
    ChangeNotifierProvider(create: (context) => SignUpProvider()),
    ChangeNotifierProvider(create: (context) => LoginProvider()),
    ChangeNotifierProvider(create: (context) => ProfileProvider()),
    ChangeNotifierProvider(create: (context) => DealProvider()),
    ChangeNotifierProvider(create: (context) => SupportProvider()),
    ChangeNotifierProvider(create: (context) => RedeemProvider()),
    ChangeNotifierProvider(create: (context) => ToggleTabProvider()),
    ChangeNotifierProvider(create: (context) => EventProvider()),
    ChangeNotifierProvider(create: (context) => ThemeProvider()),
    ChangeNotifierProvider(create: (context) => NotificationProvider()),
    ChangeNotifierProvider(create: (context) => EventDetailProvider()),
    ChangeNotifierProvider(create: (context) => UserProvider()),
  ], child: const MyApp()));
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  Widget build(BuildContext context) {
    return Consumer<ThemeProvider>(builder: (context, provider, child) {
      SystemChrome.setSystemUIOverlayStyle(
        SystemUiOverlayStyle(
          statusBarColor: AppTheme.transparent,
          statusBarIconBrightness: provider.currentBrightness,
          statusBarBrightness: provider.currentBrightness,
        ),
      );
      return GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () {
          FocusManager.instance.primaryFocus?.unfocus();
        },
        child: GetMaterialApp(
          title: 'SquareOne Community',
          theme: provider.themeData,
          home: const SplashScreen(),
        ),
      );
    });
  }
}

// class ApiTester extends StatelessWidget {
//   const ApiTester({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Center(
//         child: ElevatedButton(
//           onPressed: () {
//             sendWhatsAppMessage(
//                 '485942147942394',
//                 'EAAG3xTezRZA4BO0eMAMflwgZCCbq8RkuZBDUf4tLokNW8LVqrfzz06fhg00aeQyZApH7aL7YHU9t9rZC2kY4cjJhsQuZCuA85PVv4uCXdfmUWjAEMbV5ZCxydn0q7Vc3ejnK476uE1TbbXnEHcRqbITMpPlBfRVHdOZBvZCHvukFElvGXs8zr403P4HG84DGq0Ww0zdNYY4k2V8j5NlDjxnqQGUyEZABAZD',
//                 '03123352687',);
//           },
//           child: const Text('Send'),
//         ),
//       ),
//     );
//   }
// }

// Future<void> sendWhatsAppMessage(
//     String id, String accessToken, String recipient) async {
//   final String url = 'https://graph.facebook.com/v21.0/$id/messages';

//   final Map<String, dynamic> body = {
//     "messaging_product": "whatsapp",
//     "to": recipient,
//     "type": "template",
//     "template": {
//       "name": "hello_world",
//       "language": {"code": "en_US"}
//     }
//   };

//   final response = await http.post(
//     Uri.parse(url),
//     headers: {
//       'Authorization': 'Bearer $accessToken',
//       'Content-Type': 'application/json',
//     },
//     body: jsonEncode(body),
//   );

//   if (response.statusCode == 200) {
//     print('Message sent successfully: ${response.body}');
//   } else {
//     print('Failed to send message: ${response.statusCode} - ${response.body}');
//   }
// }
