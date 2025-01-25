import 'package:flutter/cupertino.dart';
import 'package:squareone_community/constants/app_exports.dart';
import 'package:squareone_community/provider/themeprovider/theme_provider.dart';
import 'package:squareone_community/screens/notificationscreen/notification_screen.dart';

class ProfileDrawer extends StatelessWidget {
  const ProfileDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    UserData user = DataStore.userProfile();
    GetStorage storage = GetStorage();
    return Drawer(
      backgroundColor: Theme.of(context).colorScheme.surface,
      child: SafeArea(
        child: Column(
          children: [
            CircleAvatar(
              radius: 62,
              backgroundColor: AppTheme.red,
              child: CircleAvatar(
                backgroundImage: CachedNetworkImageProvider(user.profileImage),
                radius: 60,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              user.fullName,
              style: AppTheme.darkText(
                  context: context, fontSize: 18, isBold: true),
            ),
            Text(
              user.whatsAppNo,
              style: AppTheme.darkText(
                  context: context, fontSize: 14, isBold: true),
            ),
            Divider(
              color: Theme.of(context).colorScheme.inversePrimary,
            ),
            ListTile(
              leading: Icon(
                Icons.edit,
                color: Theme.of(context).colorScheme.primary,
              ),
              title: Text(
                'Edit Profile',
                style: AppTheme.darkText(context: context, fontSize: 16),
              ),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => ProfileUpdateScreen(
                        initialFullname: user.fullName,
                        initialDob: user.dateOfBirth,
                        initialLocation: user.location,
                        initialGender: user.gender),
                  ),
                );
              },
            ),
            ListTile(
              leading: Icon(
                Icons.star_rate,
                color: Theme.of(context).colorScheme.primary,
              ),
              title: Text(
                'Rate Us',
                style: AppTheme.darkText(context: context, fontSize: 16),
              ),
              onTap: () {
                // Handle rate us tap
              },
            ),
            ListTile(
              leading: Icon(
                Icons.notifications,
                color: Theme.of(context).colorScheme.primary,
              ),
              title: Text(
                'Notifications',
                style: AppTheme.darkText(context: context, fontSize: 16),
              ),
              onTap: () {
                Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => NotificationScreen()));
              },
            ),
            ListTile(
              leading: Icon(
                Icons.logout,
                color: Theme.of(context).colorScheme.primary,
              ),
              title: Text(
                'Sign Out',
                style: AppTheme.darkText(context: context, fontSize: 16),
              ),
              onTap: () {
                storage.remove('userData');
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const LoginScreen(),
                  ),
                  (route) => false,
                );
              },
            ),
            Consumer<ThemeProvider>(builder: (context, provider, child) {
              return ListTile(
                leading: Icon(
                  Icons.dark_mode,
                  color: Theme.of(context).colorScheme.primary,
                ),
                title: Text(
                  'Dark Mode',
                  style: AppTheme.darkText(context: context, fontSize: 16),
                ),
                onTap: () {
                  provider.toggleTheme();
                },
                trailing: CupertinoSwitch(
                    value: provider.isDarkMode,
                    onChanged: (bool value) {
                      provider.toggleTheme();
                    }),
              );
            }),
          ],
        ),
      ),
    );
  }
}
