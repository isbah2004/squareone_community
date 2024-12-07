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
              Stack(
                children: [
                  Column(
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
                                showModalBottomSheet(
                                  context: context,
                                  builder: (BuildContext context) {
                                    return Container(
                                      width: context.width,
                                      decoration: const BoxDecoration(
                                        color: Colors.white,
                                        borderRadius: BorderRadius.only(
                                          topLeft: Radius.circular(20),
                                          topRight: Radius.circular(20),
                                        ),
                                      ),
                                      height: 200,
                                      child: Column(
                                        children: <Widget>[
                                          SizedBox(
                                            height: 60,
                                            child: ListTile(
                                              leading: const Icon(
                                                Icons.account_circle,
                                                color: AppTheme.red,
                                              ),
                                              title: const Text('Profile'),
                                              onTap: () {
                                                Navigator.pop(context);
                                              },
                                            ),
                                          ),
                                          SizedBox(
                                            height: 60,
                                            child: ListTile(
                                              leading: const Icon(
                                                Icons.settings,
                                                color: AppTheme.red,
                                              ),
                                              title: const Text('Settings'),
                                              onTap: () {
                                                Navigator.pop(context);
                                              },
                                            ),
                                          ),
                                          SizedBox(
                                            height: 60,
                                            child: ListTile(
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
                        decoration: BoxDecoration(
                          color: Theme.of(context).colorScheme.surface,
                          borderRadius: const BorderRadius.only(
                            topLeft: Radius.circular(20),
                            topRight: Radius.circular(20),
                          ),
                        ),
                        child: Column(
                          children: [
                            Padding(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 15, vertical: 20),
                              child: Align(
                                  alignment: Alignment.topRight,
                                  child: CircleAvatar(
                                      backgroundColor:
                                          Theme.of(context).colorScheme.primary,
                                      child: const Icon(Icons.edit))),
                            ),
                            Padding(
                              padding: const EdgeInsets.fromLTRB(15, 30, 15, 0),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const SizedBox(height: 20),
                                  Container(
                                    decoration: BoxDecoration(
                                      color: Colors.grey.shade50,
                                      borderRadius: BorderRadius.circular(
                                        20,
                                      ),
                                    ),
                                    child: ListTile(
                                      leading: const Icon(Icons.person,
                                          color: AppTheme.red),
                                      title: Text(
                                        'Username',
                                        style: AppTheme.darkText(
                                            context: context, isBold: true),
                                      ),
                                      subtitle: Text(
                                        'John Doe',
                                        style: AppTheme.greyText(
                                            context: context, fontSize: 14),
                                      ),
                                    ),
                                  ),
                                  const SizedBox(height: 20),
                                  Container(
                                    decoration: BoxDecoration(
                                      color: Colors.grey.shade50,
                                      borderRadius: BorderRadius.circular(
                                        20,
                                      ),
                                    ),
                                    child: ListTile(
                                      leading: const Icon(Icons.phone,
                                          color: AppTheme.red),
                                      title: Text(
                                        'WhatsApp Number',
                                        style: AppTheme.darkText(
                                            context: context, isBold: true),
                                      ),
                                      subtitle: Text(
                                        '+1234567890',
                                        style: AppTheme.greyText(
                                            context: context, fontSize: 14),
                                      ),
                                    ),
                                  ),
                                  const SizedBox(height: 20),
                                  Container(
                                    decoration: BoxDecoration(
                                      color: Colors.grey.shade50,
                                      borderRadius: BorderRadius.circular(
                                        20,
                                      ),
                                    ),
                                    child: ListTile(
                                      leading: const Icon(Icons.cake,
                                          color: AppTheme.red),
                                      title: Text(
                                        'Date of Birth',
                                        style: AppTheme.darkText(
                                            context: context, isBold: true),
                                      ),
                                      subtitle: Text(
                                        '01 January 1990',
                                        style: AppTheme.greyText(
                                            context: context, fontSize: 14),
                                      ),
                                    ),
                                  ),
                                  const SizedBox(height: 20),
                                  Container(
                                    decoration: BoxDecoration(
                                      color: Colors.grey.shade50,
                                      borderRadius: BorderRadius.circular(
                                        20,
                                      ),
                                    ),
                                    child: ListTile(
                                      leading: const Icon(Icons.location_on,
                                          color: AppTheme.red),
                                      title: Text(
                                        'Location',
                                        style: AppTheme.darkText(
                                            context: context, isBold: true),
                                      ),
                                      subtitle: Text(
                                        'New York, USA',
                                        style: AppTheme.greyText(
                                            context: context, fontSize: 14),
                                      ),
                                    ),
                                  ),
                                  const SizedBox(height: 20),
                                  Container(
                                    decoration: BoxDecoration(
                                      color: Colors.grey.shade50,
                                      borderRadius: BorderRadius.circular(
                                        20,
                                      ),
                                    ),
                                    child: ListTile(
                                      leading: const Icon(Icons.wc,
                                          color: AppTheme.red),
                                      title: Text(
                                        'Gender',
                                        style: AppTheme.darkText(
                                            context: context, isBold: true),
                                      ),
                                      subtitle: Text(
                                        'Male',
                                        style: AppTheme.greyText(
                                            context: context, fontSize: 14),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  Padding(
                    padding: EdgeInsets.only(top: context.height / 6.5),
                    child: Align(
                      alignment: Alignment.topCenter,
                      child: CircleAvatar(
                        radius: 72,
                        backgroundColor: AppTheme.red,
                        child: CircleAvatar(
                          backgroundImage: image,
                          radius: 70,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}
