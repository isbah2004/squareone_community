import 'package:squareone_community/constants/app_exports.dart';

class ProfileTab extends StatelessWidget {
  const ProfileTab({super.key});

  @override
  Widget build(BuildContext context) {
    ImageProvider image = const NetworkImage(
        'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcS7Qph8rkk_csy9IMEaAcX09DYGp-ayZ_OFEg&s');
    return Stack(
      children: [
        Image.asset(
          'assets/images/profile_background.jpg',
          fit: BoxFit.fill,
        ),
        SingleChildScrollView(
          scrollDirection: Axis.vertical,
          child: Column(
            children: [
              SizedBox(
                width: context.width,
                height: context.height / 4.5,
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(0, 50, 20, 0),
                  child: Align(
                    alignment: Alignment.topRight,
                    child: InkWell(
                      onTap: () {
                        Scaffold.of(context).openDrawer();
                        // Open custom drawer
                        showModalBottomSheet(
                          context: context,
                          builder: (BuildContext context) {
                            return Container(
                              decoration: const BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.only(
                                  topLeft: Radius.circular(20),
                                  topRight: Radius.circular(20),
                                ),
                              ),
                              height: 250,
                              child: Column(
                                children: <Widget>[
                                  ListTile(
                                    leading: const Icon(
                                      Icons.account_circle,
                                      color: AppTheme.red,
                                    ),
                                    title: const Text('Profile'),
                                    onTap: () {
                                      Navigator.pop(context);
                                    },
                                  ),
                                  ListTile(
                                    leading: const Icon(
                                      Icons.settings,
                                      color: AppTheme.red,
                                    ),
                                    title: const Text('Settings'),
                                    onTap: () {
                                      Navigator.pop(context);
                                    },
                                  ),
                                  ListTile(
                                    leading: const Icon(
                                      Icons.logout,
                                      color: AppTheme.red,
                                    ),
                                    title: const Text('Logout'),
                                    onTap: () {
                                      Navigator.pushAndRemoveUntil(
                                          context,
                                          MaterialPageRoute(
                                              builder: (context) =>
                                                  const LoginScreen()),
                                          (route) => false);
                                      Navigator.pop(context);
                                    },
                                  ),
                                ],
                              ),
                            );
                          },
                        );
                      },
                      child: const Icon(
                        Icons.menu,
                        color: AppTheme.white,
                        size: 40,
                      ),
                    ),
                  ),
                ),
              ),
              Container(
                width: context.width,
                height: context.height * 1.5,
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.surface,
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(20),
                    topRight: Radius.circular(20),
                  ),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(15.0),
                  child: Align(
                    alignment: Alignment.topCenter,
                    child: CircleAvatar(
                      radius: 62,
                      backgroundColor: AppTheme.red,
                      child: CircleAvatar(
                        backgroundImage: image,
                        radius: 60,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
