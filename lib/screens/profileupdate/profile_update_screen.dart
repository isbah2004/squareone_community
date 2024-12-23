import 'package:squareone_community/constants/app_exports.dart';

class ProfileUpdateScreen extends StatefulWidget {
  final String initialFullname;
  final String initialWhatsappNumber;
  final String initialDob;
  final String initialLocation;
  final String initialGender;

  const ProfileUpdateScreen({
    super.key,
    required this.initialFullname,
    required this.initialWhatsappNumber,
    required this.initialDob,
    required this.initialLocation,
    required this.initialGender,
  });

  @override
  State<ProfileUpdateScreen> createState() => _ProfileUpdateScreenState();
}

class _ProfileUpdateScreenState extends State<ProfileUpdateScreen> {
  late TextEditingController fullnameController;
  late FocusNode fullnameFocusNode;

  late TextEditingController whatsappNumberController;
  late FocusNode whatsappNumberFocusNode;

  late TextEditingController dobController;
  late FocusNode dobFocusNode;

  late FocusNode locationFocusNode;
  late FocusNode genderFocusNode;

  @override
  void initState() {
    super.initState();
    fullnameController = TextEditingController(text: widget.initialFullname);
    fullnameFocusNode = FocusNode();

    whatsappNumberController = TextEditingController(text: widget.initialWhatsappNumber);
    whatsappNumberFocusNode = FocusNode();

    dobController = TextEditingController(text: widget.initialDob);
    dobFocusNode = FocusNode();

    locationFocusNode = FocusNode();
    genderFocusNode = FocusNode();
  }

  @override
  void dispose() {
    fullnameController.dispose();
    fullnameFocusNode.dispose();
    whatsappNumberController.dispose();
    whatsappNumberFocusNode.dispose();
    dobController.dispose();
    dobFocusNode.dispose();
    locationFocusNode.dispose();
    genderFocusNode.dispose();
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
            child: Column(
              children: [
                const ButtonBack(),
                const SizedBox(
                  height: 30,
                ),
                Align(
                  alignment: Alignment.center,
                  child: Image.asset(
                    'assets/images/one group lpogo2.png',
                    height: 120,
                  ),
                ),
                const SizedBox(height: 50),
                VisibleTextField(enabled: true,
                  hintText: 'Username',
                  controller: fullnameController,
                  focusNode: fullnameFocusNode,
                  keyboardType: TextInputType.name,
                ),
                const SizedBox(
                  height: 30,
                ),
                VisibleTextField(
                  enabled: true,
                  hintText: 'Whatsapp Number',
                  controller: whatsappNumberController,
                  focusNode: whatsappNumberFocusNode,
                  keyboardType: TextInputType.phone,
                ),
                const SizedBox(
                  height: 30,
                ),
                // Date of Birth Field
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
                          "${pickedDate.day}/${pickedDate.month}/${pickedDate.year}";
                     
                    }
                  },
                  child: AbsorbPointer(
                    child: VisibleTextField(enabled: true,
                      suffix: const Icon(Icons.arrow_drop_down),
                      hintText: 'Date of Birth',
                      controller: dobController,
                      focusNode: dobFocusNode,
                      keyboardType: TextInputType.datetime,
                    ),
                  ),
                ),
                const SizedBox(
                  height: 30,
                ),
                // Location Field
                Consumer(
                  builder: (context, signupProvider, child) {
                    return ReusableDropdownField(enabled: true,
                      hintText: 'Location',
                      value: '',
                      items: const [],
                      onChanged: (String? newValue) {
                       
                      },
                      focusNode: locationFocusNode,
                    );
                  },
                ),
                const SizedBox(
                  height: 30,
                ),
                // Gender Field
                ReusableDropdownField(enabled: true,
                  hintText: 'Gender',
                  value: '',
                  items: const ['Male', 'Female'],
                  onChanged: (String? newValue) {
                   
                  },
                  focusNode: genderFocusNode,
                ),
                const SizedBox(
                  height: 30,
                ),
                 const SizedBox(
                    height: 30,
                  ),
                  PrimaryButton(
                      onTap: () {}, title: 'Update', isLoading: false),
                 
              ],
            ),
          ),
        ),
      ),
    );
  }
}
