import 'package:flutter/cupertino.dart';
import 'package:squareone_community/constants/app_exports.dart';
import 'package:squareone_community/screens/notificationscreen/notification_screen.dart';
import 'package:squareone_community/screens/redeemeddeals/redeemed_deals.dart';

class ProfileDrawer extends StatelessWidget {
  const ProfileDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    GetStorage storage = GetStorage();
    return Consumer<UserProvider>(builder: (context, provider, child) {
      UserData user = provider.user!;
      return Drawer(
        width: context.width * 0.7,
        backgroundColor: Theme.of(context).colorScheme.surface,
        child: SafeArea(
          child: Column(
            children: [
              CircleAvatar(
                radius: 57,
                backgroundColor: AppTheme.red,
                child: CircleAvatar(
                  radius: 55,
                  backgroundColor:
                      Colors.grey.shade300, // Placeholder background
                  child: ClipOval(
                    child: CachedNetworkImage(
                      imageUrl: user.profileImage,
                      placeholder: (context, url) => CircularProgressIndicator(
                        color: Colors.white,
                      ), // Loader
                      errorWidget: (context, url, error) => Icon(
                        Icons.error,
                        color: Colors.white,
                      ), // Fallback
                      fit: BoxFit.fill,
                      width: 120, // Ensures proper cropping
                      height: 120,
                    ),
                  ),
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
                indent: 5,
                endIndent: 5,
                color: Theme.of(context).colorScheme.tertiaryFixedDim,
              ),
              ListTile(
                leading: Icon(
                  Icons.edit,
                  color: Theme.of(context).colorScheme.primary,
                ),
                title: Text(
                  'Edit Profile',
                  style: AppTheme.darkText(context: context, fontSize: 14),
                ),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => ProfileUpdateScreen(
                        initialFullname: user.fullName,
                        initialDob: user.dateOfBirth,
                        initialLocation: user.location,
                        initialGender: user.gender,
                        initialImageUrl: user.profileImage,
                      ),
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
                  style: AppTheme.darkText(context: context, fontSize: 14),
                ),
                onTap: () {},
              ),
              ListTile(
                leading: Icon(
                  Icons.shopping_cart,
                  color: Theme.of(context).colorScheme.primary,
                ),
                title: Text(
                  'Redeemed Deals',
                  style: AppTheme.darkText(context: context, fontSize: 14),
                ),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => RedeemedDeals(),
                    ),
                  );
                },
              ),
              ListTile(
                leading: Icon(
                  Icons.notifications,
                  color: Theme.of(context).colorScheme.primary,
                ),
                title: Text(
                  'Notifications',
                  style: AppTheme.darkText(context: context, fontSize: 14),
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
                  style: AppTheme.darkText(context: context, fontSize: 14),
                ),
                onTap: () {
                  Navigator.pushAndRemoveUntil(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const LoginScreen(),
                    ),
                    (route) => false,
                  );

                  Timer(Duration(seconds: 3), () {
                    storage.remove('userData');
                  });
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
                    style: AppTheme.darkText(context: context, fontSize: 14),
                  ),
                  onTap: () {
                    provider.toggleTheme();
                  },
                  trailing: Transform.scale(
                    scale: 0.8, // Reduce the size of the switch
                    child: CupertinoSwitch(
                      value: provider.isDarkMode,
                      onChanged: (bool value) {
                        provider.toggleTheme();
                      },
                    ),
                  ),
                );
              }),
            ],
          ),
        ),
      );
    });
  }
}
