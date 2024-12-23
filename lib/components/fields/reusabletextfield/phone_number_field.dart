import 'package:squareone_community/constants/app_exports.dart';
import 'package:intl_phone_field/phone_number.dart';

class PhoneNumberField extends StatefulWidget {
  final String hintText;
  final TextEditingController controller;
  final FocusNode? focusNode;
  final FutureOr<String?> Function(PhoneNumber?)? validator;
  final void Function(String)? onFieldSubmitted;
  final EdgeInsetsGeometry? margin, padding;
  final bool enabled;
  const PhoneNumberField({
    super.key,
    required this.hintText,
    required this.controller,
    this.focusNode,
    this.validator,
    this.onFieldSubmitted,
    this.margin,
    this.padding,
   required this.enabled ,
  });

  @override
  State<PhoneNumberField> createState() => _PhoneNumberFieldState();
}

class _PhoneNumberFieldState extends State<PhoneNumberField> {
 

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          widget.hintText,
          style: AppTheme.darkText(context: context, isBold: true),
        ),
        const SizedBox(height: 10),
        IntlPhoneField(
          enabled: widget.enabled,
          keyboardType: TextInputType.phone,
          controller: widget.controller,
          focusNode: widget.focusNode,
          validator: widget.validator,
          onSubmitted: widget.onFieldSubmitted,
          decoration: InputDecoration(
            hintStyle: AppTheme.darkText(context: context),
            hintText: widget.hintText,
            labelStyle: AppTheme.darkText(context: context),
            counterStyle: AppTheme.darkText(context: context),
            errorStyle: AppTheme.darkText(context: context),
            helperStyle: AppTheme.darkText(context: context),
            prefixStyle: AppTheme.darkText(context: context),
            suffixStyle: AppTheme.darkText(context: context),
            floatingLabelStyle: AppTheme.darkText(context: context),
            contentPadding: widget.padding,
          ),
          initialCountryCode: 'PK',
          onCountryChanged: (code) {
           
          },
          onChanged: (phone) {
         
          },
        ),
      ],
    );
  }
}
