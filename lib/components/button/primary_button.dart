import 'package:squareone_community/constants/app_exports.dart';

class PrimaryButton extends StatelessWidget {
  final VoidCallback onTap;
  final String title;
  final bool isLoading;
  final double? width;
  const PrimaryButton(
      {super.key,
      required this.onTap,
      required this.title,
      required this.isLoading,
      this.width});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        alignment: Alignment.center,
        height: 50,
        width: width ?? context.width,
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            color: Theme.of(context).colorScheme.primary),
        child: isLoading
            ? const CircularProgressIndicator(
              strokeWidth: 2.0, // Reduced the stroke width
              color: Colors.white,
              )
            : Text(
                title,
                style: AppTheme.whiteText(
                    fontSize: 18, fontWeight: FontWeight.w500),
              ),
      ),
    );
  }
}
