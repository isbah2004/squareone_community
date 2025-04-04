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
            scrollDirection: Axis.vertical,
            child: Form(
              key: _formKey,
              child:
                  Consumer<SignUpProvider>(builder: (context, provider, child) {
                return Column(
                  children: [
                    const ButtonBack(),
                    const SizedBox(
                      height: 30,
                    ),
                    Center(
                      child: SvgPicture.asset(
                        'assets/svg/logo.svg',
                        height: 120,
                        colorFilter: const ColorFilter.mode(
                            AppTheme.red, BlendMode.srcIn),
                      ),
                    ),
                    const SizedBox(height: 50),
                    VisibleTextField(
                      enabled: !provider.loading,
                      onFieldSubmitted: (value) {
                        Utils.fieldFocusChange(context, fullnameFocusNode,
                            whatsappNumberFocusNode);
                      },
                      hintText: 'Username',
                      controller: fullnameController,
                      focusNode: fullnameFocusNode,
                      keyboardType: TextInputType.name,
                    ),
                    const SizedBox(
                      height: 30,
                    ),

                    PhoneNumberField(
                      onChanged: (phone) {
                        provider.phoneCode = phone.countryCode;
                      },
                      focusNode: whatsappNumberFocusNode,
                      hintText: 'WhatsApp Number',
                      controller: whatsappNumberController,
                      enabled: !provider.loading,
                      onFieldSubmitted: (value) {
                        Utils.fieldFocusChange(context, whatsappNumberFocusNode,
                            passwordFocusNode);
                      },
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                    PasswordTextField(
                      enabled: !provider.loading,
                      controller: passwordController,
                      focusNode: passwordFocusNode,
                      onFieldSubmitted: (p0) {},
                      validator: (value) {
                        return Utils.validatePassword(value!);
                      },
                    ),
                    SizedBox(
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
                      height: 40,
                    ),

                    PrimaryButton(
                      onTap: () {
                        // if (_formKey.currentState!.validate()) {
                        //   log(whatsappNumberController.text.toString());
                        // }
                        if (_formKey.currentState!.validate()) {
                          provider.register(
                            context: context,
                            fullName: fullnameController.text,
                            password: passwordController.text,
                            whatsAppNo: whatsappNumberController.text,
                          );
                        }
                      },
                      title: 'Register',
                      isLoading: provider.loading,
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
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            "Already have an Account? ",
                            style: AppTheme.darkText(
                                context: context, fontSize: 14),
                          ),
                          Text(
                            "Login",
                            style: AppTheme.redText(
                                context: context, fontSize: 14),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(
                      height: 60,
                    )
                  ],
                );
              }),
            ),
          ),
        ),
      ),
    );
  }
}
