import 'package:squareone_community/constants/app_exports.dart';

class ButtonBack extends StatelessWidget {
  const ButtonBack({super.key});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        if (Navigator.canPop(context)) {
          Navigator.pop(context);
        }
      },
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const Icon(
            size: 30,
            Icons.arrow_back_ios,
          ),
          Text(
            'Back',
            style:
                AppTheme.darkText(context: context, isBold: true, fontSize: 23),
          ),
        ],
      ),
    );
  }
}
