import 'package:squareone_community/components/cards/notificationscards/general_notification_card.dart';
import 'package:squareone_community/components/cards/notificationscards/non_general_notification.dart';
import 'package:squareone_community/constants/app_exports.dart';
import 'package:squareone_community/models/notification.dart';

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.surface,
        centerTitle: true,
        title: Text(
          'Notifications',
          style: AppTheme.darkText(context: context, fontSize: 22),
        ),
        leading: IconButton(
            onPressed: () {
              if (Navigator.canPop(context)) {
                Navigator.pop(context);
              }
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (context) => DashboardScreen()),
                (route) => false,
              );
            },
            icon: Icon(
              Icons.arrow_back_ios,
              color: Theme.of(context).colorScheme.primary,
            )),
      ),
      backgroundColor: Theme.of(context).colorScheme.surface,
      body: Consumer<NotificationProvider>(builder: (context, provider, child) {
        return SafeArea(
          child: FutureBuilder(
            future: provider.fetchNotifications(context),
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return Center(child: CircularProgressIndicator());
              } else if (snapshot.hasError) {
                return Center(child: Text('Error loading notifications'));
              } else {
                return provider.notifications.isEmpty
                    ? Center(
                        child: NoData(),
                      )
                    : Column(
                        children: [
                          Expanded(
                            child: ListView.builder(
                              itemCount: provider.notifications.length,
                              itemBuilder: (context, index) {
                                NotificationModel notification =
                                    provider.notifications[index];

                                return Padding(
                                  padding: const EdgeInsets.symmetric(
                                      vertical: 8, horizontal: 16.0),
                                  child: Padding(
                                    padding: const EdgeInsets.symmetric(
                                        vertical: 10),
                                    child: notification.type == 'general'
                                        ? GeneralNotificationCard(
                                            title: notification.title,
                                            subtitle: notification.description,
                                          )
                                        : NonGeneralNotificationCard(
                                            title: notification.title,
                                            subtitle: notification.description,
                                            avatarUrl: provider.getLogoImage(
                                                notification: notification,
                                                context: context),
                                          ),
                                  ),
                                );
                              },
                            ),
                          ),
                        ],
                      );
              }
            },
          ),
        );
      }),
    );
  }
}
