import 'package:squareone_community/constants/app_exports.dart';

// Add this formatter class
class TripleDashFormatter extends TextInputFormatter {
  final int maxLength;
  
  TripleDashFormatter({this.maxLength = 11});

  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    if (newValue.text.isEmpty) {
      return newValue;
    }

    String cleanedText = newValue.text.replaceAll(RegExp(r'[^a-zA-Z0-9]'), '');
    
    if (cleanedText.length > maxLength) {
      return oldValue;
    }

    StringBuffer formattedText = StringBuffer();
    for (int i = 0; i < cleanedText.length; i++) {
      formattedText.write(cleanedText[i]);
      if ((i + 1) % 3 == 0 && i + 1 != cleanedText.length) {
        formattedText.write('-');
      }
    }

    return TextEditingValue(
      text: formattedText.toString(),
      selection: TextSelection.collapsed(offset: formattedText.length),
    );
  }
}

class RedeemBottomSheet extends StatefulWidget {
  final String code, dealId, brandId;

  const RedeemBottomSheet({
    super.key,
    required this.code,
    required this.dealId,
    required this.brandId,
  });

  @override
  State<RedeemBottomSheet> createState() => _RedeemBottomSheetState();
}

class _RedeemBottomSheetState extends State<RedeemBottomSheet> {
  final key = GlobalKey<FormState>();
  TextEditingController codeController = TextEditingController();
  FocusNode codeFocusNode = FocusNode();

  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      FocusScope.of(context).requestFocus(codeFocusNode);
    });
    super.initState();
  }

  @override
  void dispose() {
    codeController.dispose();
    codeFocusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: key,
      child: Container(
        height: context.height / 1,
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.surface,
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 40,
              height: 4,
              margin: EdgeInsets.symmetric(vertical: 12),
              decoration: BoxDecoration(
                color: Colors.grey[600],
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            Padding(
              padding: EdgeInsets.all(24),
              child: Column(
                children: [
                  SizedBox(height: 24),
                  TextFormField(
                    controller: codeController,
                    focusNode: codeFocusNode, // Add the focus node here
                    maxLength: 11,
                    textAlign: TextAlign.center,
                    decoration: InputDecoration(
                      disabledBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: AppTheme.red),
                        borderRadius: BorderRadius.circular(28),
                      ),
                      border: OutlineInputBorder(
                        borderSide: BorderSide(color: AppTheme.red),
                        borderRadius: BorderRadius.circular(28),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: AppTheme.red),
                        borderRadius: BorderRadius.circular(28),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: AppTheme.red),
                        borderRadius: BorderRadius.circular(28),
                      ),
                      errorBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: AppTheme.red, width: 2),
                        borderRadius: BorderRadius.circular(28),
                      ),
                    ),
                    style: TextStyle(color: AppTheme.red),
                    cursorColor: AppTheme.red,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter a code';
                      }
                      if (value.length < 11) {
                        return 'Please enter a valid code';
                      }
                      if (value != widget.code) {
                        return 'Invalid code';
                      }
                      return null;
                    },
                    inputFormatters: [

                      TripleDashFormatter(maxLength: 9), // Use the custom formatter
                    ],
                  ),
                  Consumer<RedeemProvider>(builder: (context, provider, child) {
                    return PrimaryButton(
                      width: context.width / 2,
                      onTap: () {
                        if (key.currentState!.validate()) {
                          provider.redeemCode(
                            dealId: widget.dealId,
                            brandId: widget.brandId,
                            context: context
                          );
                        }
                      },
                      title: 'Redeem',
                      isLoading: provider.loading
                    );
                  }),
                  SizedBox(height: 24),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}