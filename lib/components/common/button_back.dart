import 'package:squareone_community/constants/app_exports.dart';

class ButtonBack extends StatelessWidget {
  const ButtonBack({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 15),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          InkWell(
            onTap: () { 
              if (Navigator.canPop(context)) {
                Navigator.pop(context);
              } else {
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(builder: (context) => DashboardScreen()),
                  (route) => false,
                );
              }
            },
            child: const Icon(
              size: 24,
              Icons.arrow_back_ios,
              color: AppTheme.red,
            ),
          ),
          InkWell(
            onTap: () {
              if (Navigator.canPop(context)) {
                Navigator.pop(context);
              }
            },
            child: Text(
              'Back',
              style: AppTheme.darkText(
                  context: context, isBold: true, fontSize: 18),
            ),
          ),
        ],
      ),
    );
  }
}
