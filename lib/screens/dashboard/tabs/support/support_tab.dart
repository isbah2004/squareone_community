import 'package:squareone_community/constants/app_exports.dart';

class SupportTab extends StatefulWidget {
  const SupportTab({super.key});

  @override
  State<SupportTab> createState() => _SupportTabState();
}

class _SupportTabState extends State<SupportTab> {
  TextEditingController titleController = TextEditingController();
  FocusNode titleFocusNode = FocusNode();
  FocusNode messageFocusNode = FocusNode();
  TextEditingController messageController = TextEditingController();
  final formKey = GlobalKey<FormState>();
  @override
  void dispose() {
    titleController.dispose();
    messageController.dispose();
    titleFocusNode.dispose();
    messageFocusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15),
          child: SingleChildScrollView(
            keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
            scrollDirection: Axis.vertical,
            child:
                Consumer<SupportProvider>(builder: (context, provider, child) {
              return Form(
                key: formKey,
                child: Column(
                  children: [
                    const SizedBox(
                      height: 25,
                    ),
                    SvgPicture.asset(
                      'assets/svg/logo.svg',
                      height: 100,
                      colorFilter:
                          const ColorFilter.mode(AppTheme.red, BlendMode.srcIn),
                    ),
                    SizedBox(
                      height: context.height / 12,
                    ),
                    TextFormField(
                      validator: (p0) {
                        if (p0!.isEmpty) {
                          return 'Title is required';
                        }
                        return null;
                      },
                      maxLines: 1,
                      minLines: 1,
                      controller: titleController,
                      focusNode: titleFocusNode,
                      onFieldSubmitted: (value) {
                        Utils.fieldFocusChange(
                            context, titleFocusNode, messageFocusNode);
                      },
                      cursorColor: AppTheme.red,
                      decoration: InputDecoration(
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                        hintStyle: GoogleFonts.poppins(),
                        hintText: 'Title',
                      ),
                    ),
                    const SizedBox(
                      height: 30,
                    ),
                    TextFormField(
                      focusNode: messageFocusNode,
                      validator: (p0) {
                        if (p0!.isEmpty) {
                          return 'Message is required';
                        }
                        return null;
                      },
                      maxLines: null,
                      minLines: 5,
                      controller: messageController,
                      cursorColor: AppTheme.red,
                      decoration: InputDecoration(
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                        hintStyle: GoogleFonts.poppins(),
                        hintText: 'Message',
                      ),
                    ),
                    const SizedBox(
                      height: 50,
                    ),
                    PrimaryButton(
                      onTap: () {
                        if (formKey.currentState!.validate()) {
                          provider.sendMessage(
                            title: titleController.text,
                            message: messageController.text,
                            context: context,
                          );
                        }
                      },
                      title: 'Send',
                      isLoading: provider.loading,
                    ),
                    const SizedBox(
                      height: 50,
                    ),
                  ],
                ),
              );
            }),
          ),
        ),
      ),
    );
  }
}
