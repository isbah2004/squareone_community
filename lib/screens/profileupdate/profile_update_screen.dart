import 'package:image_picker/image_picker.dart';
import 'package:squareone_community/constants/app_exports.dart';

class ProfileUpdateScreen extends StatefulWidget {
  final String initialFullname;
  final String initialImageUrl;
  final String initialDob;
  final String initialLocation;
  final String initialGender;

  const ProfileUpdateScreen({
    super.key,
    required this.initialFullname,
    required this.initialDob,
    required this.initialLocation,
    required this.initialGender,
    required this.initialImageUrl,
  });

  @override
  State<ProfileUpdateScreen> createState() => _ProfileUpdateScreenState();
}

class _ProfileUpdateScreenState extends State<ProfileUpdateScreen> {
  late TextEditingController fullnameController;
  late TextEditingController dobController;
  late TextEditingController locationController;
  late TextEditingController genderController;

  @override
  void initState() {
    super.initState();
    fullnameController = TextEditingController(text: widget.initialFullname);
    dobController = TextEditingController(text: widget.initialDob);
    locationController = TextEditingController(text: widget.initialLocation);
    genderController = TextEditingController(text: widget.initialGender);
  }

  @override
  void dispose() {
    fullnameController.dispose();
    dobController.dispose();
    locationController.dispose();
    genderController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.surface,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: SingleChildScrollView(
            keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
            child:
                Consumer<ProfileProvider>(builder: (context, provider, child) {
              WidgetsBinding.instance.addPostFrameCallback((_) {
                if (provider.dateOfBirth == null &&
                    provider.gender == null &&
                    provider.location == null &&
                    provider.imageUrl == null) {
                  provider.dateOfBirth = widget.initialDob;
                  provider.gender = widget.initialGender;
                  provider.location = widget.initialLocation;
                  provider.imageUrl = widget.initialImageUrl;
                }
              });

              return Column(
                children: [
                  const ButtonBack(),
                  const SizedBox(
                    height: 30,
                  ),
                  GestureDetector(
                    onTap: () {
                      showModalBottomSheet(
                        context: context,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.vertical(
                            top: Radius.circular(25.0),
                          ),
                        ),
                        builder: (context) {
                          return Container(
                            padding: EdgeInsets.all(20),
                            height: 170,
                            decoration: BoxDecoration(
                              color: Theme.of(context).colorScheme.surface,
                              borderRadius: BorderRadius.vertical(
                                top: Radius.circular(25.0),
                              ),
                            ),
                            child: Column(
                              children: [
                                ListTile(
                                  leading: Icon(Icons.camera_alt,
                                      color: Theme.of(context)
                                          .colorScheme
                                          .primary),
                                  onTap: () {
                                    Navigator.pop(context);
                                    provider.pickImage(
                                      source: ImageSource.camera,
                                      context: context,
                                    );
                                  },
                                  title: Text('Camera',
                                      style:
                                          AppTheme.darkText(context: context)),
                                ),
                                Divider(
                                  color:
                                      Theme.of(context).colorScheme.onSurface,
                                  thickness: 1,
                                ),
                                ListTile(
                                  leading: Icon(Icons.photo_library,
                                      color: Theme.of(context)
                                          .colorScheme
                                          .primary),
                                  onTap: () {
                                    Navigator.pop(context);
                                    provider.pickImage(
                                      source: ImageSource.gallery,
                                      context: context,
                                    );
                                  },
                                  title: Text(
                                    'Gallery',
                                    style: AppTheme.lightText(context: context),
                                  ),
                                ),
                              ],
                            ),
                          );
                        },
                      );
                    },
                    child: Align(
                      alignment: Alignment.topCenter,
                      child: CircleAvatar(
                        radius: 72,
                        backgroundColor: AppTheme.red,
                        child: !provider.pickerLoading
                            ? (CircleAvatar(
                                backgroundImage: provider.image != null
                                    ? FileImage(provider.image!)
                                    : CachedNetworkImageProvider(
                                        widget.initialImageUrl,
                                      ),
                                radius: 70,
                              ))
                            : CircularProgressIndicator(
                                color: AppTheme.white,
                              ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 50),
                  VisibleTextField(
                    enabled: !provider.loading,
                    onFieldSubmitted: (value) {},
                    hintText: 'Username',
                    controller: fullnameController,
                    keyboardType: TextInputType.name,
                  ),

                  const SizedBox(
                    height: 30,
                  ),

                  GestureDetector(
                    onTap: () async {
                      DateTime? pickedDate = await showDatePicker(
                        context: context,
                        initialDate: DateTime.now(),
                        firstDate: DateTime(1900),
                        lastDate: DateTime.now(),
                      );
                      if (pickedDate != null) {
                        dobController.text =
                            "${pickedDate.day.toString().padLeft(2, '0')}-${pickedDate.month.toString().padLeft(2, '0')}-${pickedDate.year}";
                        provider.dateOfBirth = dobController.text;
                      }
                    },
                    child: AbsorbPointer(
                      child: VisibleTextField(
                        suffix: const Icon(Icons.calendar_month_rounded),
                        hintText: 'Date of Birth',
                        controller: dobController,
                        keyboardType: TextInputType.datetime,
                        onFieldSubmitted: (p0) {},
                        enabled: !provider.loading,
                      ),
                    ),
                  ),
                  const SizedBox(
                    height: 30,
                  ),

                  ReusableDropdownField(
                    hintText: 'Location',
                    value: provider.location,
                    items: Constants.areas,
                    onChanged: (String? newValue) {
                      provider.location = newValue!;
                    },
                    enabled: !provider.loading,
                  ),
                  const SizedBox(
                    height: 30,
                  ),
                  // Gender Field
                  ReusableDropdownField(
                    hintText: 'Gender',
                    value: provider.gender,
                    items: Constants.genders,
                    onChanged: (String? newValue) {
                      provider.gender = newValue!;
                    },
                    enabled: !provider.loading,
                  ),
                  const SizedBox(
                    height: 30,
                  ),

                  PrimaryButton(
                    onTap: () {
                      provider.editProfile(
                          context: context, fullName: fullnameController.text);
                    },
                    title: 'Submit',
                    isLoading: provider.loading,
                  ),
                  SizedBox(
                    height: 20,
                  ),
                ],
              );
            }),
          ),
        ),
      ),
    );
  }
}
