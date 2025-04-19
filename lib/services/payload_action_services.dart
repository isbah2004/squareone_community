import 'package:squareone_community/constants/app_exports.dart';
import 'package:squareone_community/models/event.dart';
import 'package:squareone_community/models/notification.dart';
import 'package:squareone_community/screens/eventscreen/event_screen.dart';

class PayloadActions {
  static void onNotificationOpened(NotificationModel notification, context) {
    // Access the UserProvider to check if the user is logged in
    final userProvider = Provider.of<UserProvider>(context, listen: false);
    final dealProvider = Provider.of<DealProvider>(context, listen: false);
    final eventProvider = Provider.of<EventProvider>(context, listen: false);
    dealProvider.fetchAllBrands(context:context);
    eventProvider.fetchAllEvents(context:context);
    if (userProvider.user != null) {
      // User is logged in, proceed with notification actions
      switch (notification.type) {
        case 'general':
          navigatorKey.currentState!.push(
            MaterialPageRoute(builder: (context) => DashboardScreen()),
          );
          break;

        case 'deal':
     
          break;

        case 'event':
          Event currentEvent = eventProvider.events.where((event) => event.id == notification.eventId).first;
          navigatorKey.currentState!.push(
            MaterialPageRoute(
              builder: (context) => EventScreen(
                event: currentEvent,  
            ),),
          );
          break;


      }
    } else {
      // User is not logged in, redirect to login screen
      navigatorKey.currentState!.push(
        MaterialPageRoute(
          builder: (context) => LoginScreen(),
        ),
      );
    }
  }

}
