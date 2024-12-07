
import 'package:squareone_community/constants/app_exports.dart';

class VisibleTextField extends StatelessWidget {
  final String hintText;
  final TextEditingController controller;
  final TextInputType keyboardType;

  final Widget? prefix, suffix;
  final FocusNode? focusNode;
  final String? Function(String?)? validator;
  final void Function(String)? onFieldSubmitted;
  final bool? obscureText;
  final int? maxLines;
  final List<TextInputFormatter>? inputFormatters;
  final EdgeInsetsGeometry? margin, padding;

  const VisibleTextField({
    super.key,
    required this.hintText,
    required this.controller,
    required this.keyboardType,
    this.prefix,
    this.suffix,
    this.focusNode,
    this.validator,
    this.onFieldSubmitted,
    this.obscureText,
    this.maxLines = 1,
    this.inputFormatters,
    this.margin,
    this.padding,
  });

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
          inputFormatters: inputFormatters,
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