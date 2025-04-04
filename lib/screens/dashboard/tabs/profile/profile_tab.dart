import 'package:squareone_community/constants/app_exports.dart';

class ProfileTab extends StatefulWidget {
  const ProfileTab({super.key});

  @override
  State<ProfileTab> createState() => _ProfileTabState();
}

class _ProfileTabState extends State<ProfileTab> {
  @override
  Widget build(BuildContext context) {
    List<String> keys = [
      'Username',
      'WhatsApp Number',
      'Date of Birth',
      'Location',
      'Gender'
    ];
    List<IconData> icons = [
      Icons.person,
      Icons.phone,
      Icons.calendar_today,
      Icons.location_on,
      Icons.wc,
    ];

    return Consumer<UserProvider>(
      builder: (context, provider, child) {
        List<String> values = [
          provider.user!.fullName,
          provider.user!.whatsAppNo,
          provider.user!.dateOfBirth,
          provider.user!.location,
          provider.user!.gender
        ];
        return Stack(
          children: [
            SizedBox(height: 300, child: FabricBackground()),
            SingleChildScrollView(
              keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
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
                                    Scaffold.of(context).openEndDrawer();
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
                                    child: GestureDetector(
                                      onTap: () {
                                        Navigator.push(
                                            context,
                                            MaterialPageRoute(
                                                builder: (context) =>
                                                    ProfileUpdateScreen(
                                                      initialImageUrl: provider
                                                          .user!.profileImage,
                                                      initialFullname: provider
                                                          .user!.fullName,
                                                      initialDob: provider
                                                          .user!.dateOfBirth,
                                                      initialLocation: provider
                                                          .user!.location,
                                                      initialGender:
                                                          provider.user!.gender,
                                                    )));
                                      },
                                      child: CircleAvatar(
                                          backgroundColor: Theme.of(context)
                                              .colorScheme
                                              .primary,
                                          child: const Icon(Icons.edit)),
                                    ),
                                  ),
                                ),
                                Padding(
                                  padding:
                                      const EdgeInsets.fromLTRB(15, 10, 15, 0),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      ...List.generate(keys.length, (index) {
                                        return Padding(
                                          padding:
                                              const EdgeInsets.only(bottom: 20),
                                          child: Container(
                                            alignment: Alignment.topCenter,
                                            height: 70,
                                            decoration: BoxDecoration(
                                              color: Theme.of(context)
                                                  .colorScheme
                                                  .onPrimaryContainer,
                                              borderRadius:
                                                  BorderRadius.circular(
                                                20,
                                              ),
                                            ),
                                            child: ListTile(
                                              leading: Icon(icons[index],
                                                  color: AppTheme.red),
                                              title: Text(
                                                keys[index],
                                                style: AppTheme.darkText(
                                                    context: context,
                                                    fontSize: 16,
                                                    isBold: true),
                                              ),
                                              subtitle: Text(
                                                values[index],
                                                style: AppTheme.darkText(
                                                    context: context,
                                                    fontSize: 12),
                                              ),
                                            ),
                                          ),
                                        );
                                      }),
                                      const SizedBox(height: 20),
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
                            radius: 62,
                            backgroundColor: AppTheme.red,
                            child: ClipOval(
                              child: CachedNetworkImage(
                                imageUrl: provider.user!.profileImage,
                                placeholder: (context, url) =>
                                    CircularProgressIndicator(), // Loader
                                errorWidget: (context, url, error) =>
                                    Icon(Icons.error), // Fallback
                                fit: BoxFit.cover,
                                width: 120, // Ensures proper cropping
                                height: 120,
                              ),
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
      },
    );
  }
}
