import 'package:squareone_community/constants/app_exports.dart';

class ReusableTextField extends StatelessWidget {
  final String hintText;

  final Widget? prefix, suffix;
  final TextEditingController controller;
  final FocusNode? focusNode;
  final String? Function(String?)? validator;
  final void Function(String)? onFieldSubmitted;
  final TextInputType keyboardType;
  final bool? obscureText, isCNIC;
  final int? maxLines;
  final List<TextInputFormatter>? inputFormatters;
  final EdgeInsetsGeometry? margin, padding;

  const ReusableTextField(
      {super.key,
      this.prefix,
      this.suffix,
      required this.hintText,
      required this.controller,
      this.focusNode,
      this.validator,
      this.onFieldSubmitted,
      required this.keyboardType,
      this.obscureText,
      this.maxLines = 1,
      this.isCNIC = false,
      this.inputFormatters,
      this.margin,
      this.padding});
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          hintText,
          style: AppTheme.darkText(context: context, isBold: true),
        ),
        const SizedBox(height: 10),
        TextFormField(
          inputFormatters: isCNIC == true
              ? [FilteringTextInputFormatter.digitsOnly, CnicFormatter()]
              : inputFormatters,
          maxLines: maxLines,
          obscureText: obscureText ?? false,
          onFieldSubmitted: onFieldSubmitted,
          keyboardType: keyboardType,
          validator: validator,
          controller: controller,
          focusNode: focusNode,
          cursorColor: AppTheme.red,
          decoration: InputDecoration(
            hintStyle: AppTheme.darkText(context: context),
            hintText: hintText,
            
            prefixIcon: prefix,
            suffixIcon: suffix,
          ),
        ),
      ],
    );
  }
}

class CnicFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
      TextEditingValue oldValue, TextEditingValue newValue) {
    final text = newValue.text.replaceAll('-', '');
    final length = text.length;

    if (length <= 5) {
      return TextEditingValue(
        text: text,
        selection: TextSelection.collapsed(offset: length),
      );
    } else if (length <= 12) {
      return TextEditingValue(
        text: '${text.substring(0, 5)}-${text.substring(5)}',
        selection: TextSelection.collapsed(offset: length + 1),
      );
    } else if (length <= 13) {
      return TextEditingValue(
        text:
            '${text.substring(0, 5)}-${text.substring(5, 12)}-${text.substring(12)}',
        selection: TextSelection.collapsed(offset: length + 1),
      );
    } else {
      return oldValue;
    }
  }
}
