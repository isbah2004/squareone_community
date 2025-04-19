import 'package:squareone_community/components/cards/notificationscards/general_notification_card.dart';
import 'package:squareone_community/components/cards/notificationscards/non_general_notification.dart';
import 'package:squareone_community/components/dashboard/event_card.dart';
import 'package:squareone_community/constants/app_exports.dart';
import 'package:squareone_community/models/notification.dart';
import 'package:squareone_community/models/notification_result.dart';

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
          leading: Padding(
            padding: const EdgeInsets.only(left: 16),
            child: ButtonBack(),
          )),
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
                            child: ListView.separated(
                              itemCount: provider.notifications.length,
                              itemBuilder: (context, index) {
                                NotificationModel notification =
                                    provider.notifications[index];
                                NotificationResult? result =
                                    provider.getCurrentNotification(
                                        context: context,
                                        notification: notification);
                                return notification.type == 'general'
                                    ? Padding(
                                        padding: const EdgeInsets.symmetric(
                                            vertical: 8),
                                        child: GeneralNotificationCard(
                                          title: notification.title,
                                          subtitle: notification.description,
                                        ),
                                      )
                                    : result != null
                                        ? result.deal != null
                                            ? Padding(
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                        vertical: 8),
                                                child: Column(
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: [
                                                    Padding(
                                                      padding:
                                                          const EdgeInsets.only(
                                                              left: 15),
                                                      child: Text(
                                                        notification.title,
                                                        style:
                                                            AppTheme.darkText(
                                                                context:
                                                                    context,
                                                                isBold: true,
                                                                fontSize: 16),
                                                      ),
                                                    ),
                                                    SizedBox(
                                                      height: 4,
                                                    ),
                                                    Padding(
                                                      padding:
                                                          const EdgeInsets.only(
                                                              left: 15),
                                                      child: Text(
                                                        notification
                                                            .description,
                                                        style:
                                                            AppTheme.greyText(
                                                                context:
                                                                    context,
                                                                fontSize: 12),
                                                      ),
                                                    ),
                                                    SizedBox(
                                                      height: 8,
                                                    ),
                                                    DiscountCard(
                                                        deal: result.deal!,
                                                        brandId: result
                                                            .deal!.brandId),
                                                  ],
                                                ),
                                              )
                                            : Padding(
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                        vertical: 8),
                                                child: Column(
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: [
                                                    Padding(
                                                      padding:
                                                          const EdgeInsets.only(
                                                              left: 15),
                                                      child: Text(
                                                        notification.title,
                                                        style:
                                                            AppTheme.darkText(
                                                                context:
                                                                    context,
                                                                isBold: true,
                                                                fontSize: 16),
                                                      ),
                                                    ),
                                                    SizedBox(
                                                      height: 4,
                                                    ),
                                                    Padding(
                                                      padding:
                                                          const EdgeInsets.only(
                                                              left: 15),
                                                      child: Text(
                                                        notification
                                                            .description,
                                                        style:
                                                            AppTheme.greyText(
                                                                context:
                                                                    context,
                                                                fontSize: 12),
                                                      ),
                                                    ),
                                                    EventCard(
                                                        event: result.event!),
                                                  ],
                                                ),
                                              )
                                        : Center(
                                            child: Text(
                                                'No matching notification found'),
                                          );
                              },
                              separatorBuilder:
                                  (BuildContext context, int index) {
                                return Divider(
                                  indent: 20,
                                  endIndent: 20,
                                  color: Theme.of(context).colorScheme.scrim,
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
