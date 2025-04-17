import 'package:flutter/material.dart';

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
    return Card(
      child: ListTile(
        title: Text(title),
        subtitle: Text(subtitle),
      ),
    );
  }
}
