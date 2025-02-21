import 'package:squareone_community/constants/app_exports.dart';
import 'package:squareone_community/models/notification.dart';
import 'package:squareone_community/provider/notificationprovider/notification.dart';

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
                                  child: Container(
                                    decoration: BoxDecoration(
                                      color: Theme.of(context)
                                          .colorScheme
                                          .onPrimaryContainer,
                                      borderRadius: BorderRadius.circular(15),
                                      boxShadow: [
                                        BoxShadow(
                                          color: Colors.black12,
                                          blurRadius: 5,
                                          offset: Offset(0, 5),
                                        ),
                                      ],
                                    ),
                                    child: Padding(
                                      padding: const EdgeInsets.symmetric(
                                          vertical: 10),
                                      child: ListTile(
                                        // leading: Icon(Icons.camera_alt),
                                        leading: notification.type == 'general'
                                            ? Icon(Icons.camera_alt)
                                            : CircleAvatar(
                                                backgroundImage:
                                                    CachedNetworkImageProvider(
                                                  provider.getLogoImage(
                                                      notification:
                                                          notification,
                                                      context: context),
                                                ),
                                              ),
                                        title: Text(
                                          notification.title,
                                          style: AppTheme.darkText(
                                              context: context,
                                              fontSize: 17,
                                              isBold: true),
                                        ),
                                        subtitle: Text(
                                          notification.description,
                                          style: AppTheme.darkText(
                                              context: context, fontSize: 15),
                                        ),

                                        onTap: () {
                                          // Check if a deal exists with the given dealId
                                          provider.handleNavigation(
                                              notification: notification,
                                              context: context);
                                        },
                                      ),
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
