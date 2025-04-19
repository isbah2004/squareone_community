import 'package:flutter/material.dart';
import 'package:squareone_community/theme/theme_data.dart';

class GeneralNotificationCard extends StatelessWidget {
  final String title;
  final String subtitle;

  const GeneralNotificationCard({
    super.key,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text(
        title,
        style: AppTheme.darkText(context: context, fontSize: 16, isBold: true),
      ),
      subtitle: Text(
        subtitle,
        style: AppTheme.greyText(context: context, fontSize: 12),
      ),
    );
  }
}
