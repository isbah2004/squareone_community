import 'package:squareone_community/constants/app_exports.dart';

class DealSuccessBottomSheet extends StatelessWidget {
  const DealSuccessBottomSheet({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: context.width,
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
            margin: EdgeInsets.only(top: 12, bottom: 5),
            decoration: BoxDecoration(
              color: Colors.grey[600],
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          Padding(
            padding: EdgeInsets.all(24),
            child: Column(
              children: [
                Container(
                  width: 80,
                  height: 80,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: AppTheme.red,
                      width: 3,
                    ),
                  ),
                  child: Icon(
                    Icons.check_rounded,
                    color: AppTheme.red,
                    size: 50,
                  ),
                ),
                SizedBox(height: 24),
                Text(
                  'Congratulations!',
                  textAlign: TextAlign.center,
                  style: AppTheme.darkText(context: context, fontSize: 20),
                ),
                SizedBox(height: 8),
                Text('Thank you for using our app',
                    style: AppTheme.darkText(context: context, fontSize: 14)),
                SizedBox(height: 24),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// Usage Example:
