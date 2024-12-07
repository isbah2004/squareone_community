import 'package:squareone_community/constants/app_exports.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final TextEditingController fullnameController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController whatsappNumberController =
      TextEditingController();
  final TextEditingController dobController = TextEditingController();

  final FocusNode fullnameFocusNode = FocusNode();
  final FocusNode passwordFocusNode = FocusNode();
  final FocusNode whatsappNumberFocusNode = FocusNode();
  final FocusNode dobFocusNode = FocusNode();
  final FocusNode locationFocusNode = FocusNode();
  final FocusNode genderFocusNode = FocusNode();

  @override
  void dispose() {
    fullnameController.dispose();
    passwordController.dispose();
    whatsappNumberController.dispose();
    dobController.dispose();

    fullnameFocusNode.dispose();
    passwordFocusNode.dispose();
    whatsappNumberFocusNode.dispose();
    dobFocusNode.dispose();
    locationFocusNode.dispose();
    genderFocusNode.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => SignupProvider(),
      child: Scaffold(
        backgroundColor: Theme.of(context).colorScheme.surface,
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: SingleChildScrollView(
              scrollDirection: Axis.vertical,
              child: Column(
                children: [
                  const ButtonBack(),
                  const SizedBox(
                    height: 30,
                  ),
                  Center(
                    child: Image.asset(
                      'assets/images/one group lpogo2.png',
                      height: 120,
                    ),
                  ),
                  const SizedBox(height: 50),

                  VisibleTextField(
                    hintText: 'Username',
                    controller: fullnameController,
                    focusNode: fullnameFocusNode,
                    keyboardType: TextInputType.name,
                  ),
                  const SizedBox(
                    height: 30,
                  ),
                  VisibleTextField(
                    hintText: 'Password',
                    controller: passwordController,
                    focusNode: passwordFocusNode,
                    keyboardType: TextInputType.visiblePassword,
                  ),
                  const SizedBox(
                    height: 30,
                  ),
                  VisibleTextField(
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
                        Provider.of<SignupProvider>(context, listen: false)
                            .setDob(dobController.text);
                      }
                    },
                    child: AbsorbPointer(
                      child: VisibleTextField(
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
                  Consumer<SignupProvider>(
                    builder: (context, signupProvider, child) {
                      return ReusableDropdownField(
                        hintText: 'Location',
                        value: signupProvider.location.isEmpty
                            ? null
                            : signupProvider.location,
                        items: AuthConstants.areas,
                        onChanged: (String? newValue) {
                          signupProvider.setLocation(newValue!);
                        },
                        focusNode: locationFocusNode,
                      );
                    },
                  ),
                  const SizedBox(
                    height: 30,
                  ),
                  // Gender Field
                  Consumer<SignupProvider>(
                    builder: (context, signupProvider, child) {
                      return ReusableDropdownField(
                        hintText: 'Gender',
                        value: signupProvider.gender.isEmpty
                            ? null
                            : signupProvider.gender,
                        items: const ['Male', 'Female'],
                        onChanged: (String? newValue) {
                          signupProvider.setGender(newValue!);
                        },
                        focusNode: genderFocusNode,
                      );
                    },
                  ),
                  const SizedBox(
                    height: 30,
                  ),
                  PrimaryButton(
                      onTap: () {}, title: 'Register', isLoading: false),
                  const SizedBox(
                    height: 20,
                  ),
                  GestureDetector(
                    onTap: () {
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => const LoginScreen()));
                    },
                    child: Text(
                      "Already have an Account? Login",
                      style: AppTheme.redText(fontSize: 16),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

