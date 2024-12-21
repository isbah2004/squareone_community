import 'package:squareone_community/constants/app_exports.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final TextEditingController fullnameController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController whatsappNumberController = TextEditingController();
  final TextEditingController dobController = TextEditingController();

  final FocusNode fullnameFocusNode = FocusNode();
  final FocusNode passwordFocusNode = FocusNode();
  final FocusNode whatsappNumberFocusNode = FocusNode();
  final FocusNode dobFocusNode = FocusNode();
  final FocusNode locationFocusNode = FocusNode();
  final FocusNode genderFocusNode = FocusNode();

  final _formKey = GlobalKey<FormState>();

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
              child: Form(
                key: _formKey,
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
                      onFieldSubmitted: (value) {
                        Utils.fieldFocusChange(context, fullnameFocusNode, passwordFocusNode);
                      },
                      hintText: 'Username',
                      controller: fullnameController,
                      focusNode: fullnameFocusNode,
                      keyboardType: TextInputType.name,
                      validator: (value) {
                        return Utils.validateEmail(value!);
                      },
                    ),
                    const SizedBox(
                      height: 30,
                    ),
                    PasswordTextField(
                      onFieldSubmitted: (value) {
                        Utils.fieldFocusChange(context, passwordFocusNode, dobFocusNode);
                      },
                     
                      controller: passwordController,
                      focusNode: passwordFocusNode,
                     
                      validator: (value) {
                        return Utils.validatePassword(value!);
                      },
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
                          onFieldSubmitted: (p0){
                            Utils.fieldFocusChange(context, dobFocusNode, whatsappNumberFocusNode);
                          },
                        ),
                      ),
                    ), const SizedBox(
                      height: 30,
                    ), PhoneNumberField(
                      hintText: 'Whatsapp Number',
                      controller: whatsappNumberController,
                      focusNode: whatsappNumberFocusNode,
                      onFieldSubmitted: (value) {
                       
                      },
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
                      onTap: () {
                        // if (_formKey.currentState!.validate()) {
                        //   log(whatsappNumberController.text.toString());
                        // }
                            Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) => const DashboardScreen()));
                      },
                      title: 'Register',
                      isLoading: false,
                    ),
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
                        style: AppTheme.redText(context: context,fontSize: 16),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
