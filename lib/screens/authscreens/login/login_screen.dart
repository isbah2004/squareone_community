import 'package:squareone_community/constants/app_exports.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController emailController = TextEditingController();
  @override
  void dispose() {
    emailController.dispose();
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
            scrollDirection: Axis.vertical,
            child: Column(
              children: [

                Padding(padding: EdgeInsets.only(top: context.height / 8)),
                Center(
                  child: Image.asset(
                    'assets/images/one group lpogo2.png',
                    height: 120,
                  ),
                ),
                SizedBox(
                  height: context.height / 12,
                ),
                ReusableTextField(
                    hintText: 'Username',
                    controller: emailController,
                    keyboardType: TextInputType.emailAddress),
                const SizedBox(
                  height: 30,
                ),
                ReusableTextField(
                    hintText: 'Password',
                    controller: emailController,
                    keyboardType: TextInputType.emailAddress),
                const SizedBox(
                  height: 15,
                ),
                Align(
                  alignment: Alignment.centerRight,
                  child: GestureDetector(
                    onTap: () {
                      // Navigate to reset password screen
                    },
                    child: Text(
                      'Forgot Password?',
                      style: AppTheme.redText(fontSize: 16),
                    ),
                  ),
                ),
                const SizedBox(
                  height: 50,
                ),
                InkWell(
                     onTap: (){
                    // Navigate to dashboard
                    Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => const DashboardScreen()));
                  },
                  child: Container(
                    alignment: Alignment.center,
                    height: 60,
                    width: context.width,
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        color: Theme.of(context).colorScheme.primary),
                    child: Text(
                      'LOGIN',
                      style: AppTheme.whiteText(fontSize: 20, isBold: true),
                    ),
                  ),
                ),
                const SizedBox(
                  height: 20,
                ),
                GestureDetector(
                  onTap: () {
                    Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) => const SignupScreen()));
                  },
                  child: Text(
                    "Don't have an account? Sign Up",
                    style: AppTheme.redText(fontSize: 16),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
