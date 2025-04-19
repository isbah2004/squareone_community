import 'package:squareone_community/constants/app_exports.dart';

class NonGeneralNotificationCard extends StatelessWidget {
  final String title, subtitle, avatarUrl, tagLine, brandName, bannerUrl;

  const NonGeneralNotificationCard({
    super.key,
    required this.title,
    required this.subtitle,
    required this.avatarUrl,
    required this.tagLine,
    required this.brandName,
    required this.bannerUrl,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style:
              AppTheme.darkText(context: context, isBold: true, fontSize: 16),
        ),
        SizedBox(
          height: 4,
        ),
        Text(
          title,
          style: AppTheme.greyText(context: context, fontSize: 12),
        ),
        SizedBox(
          height: 16,
        ),
        ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: CachedNetworkImage(
            imageUrl: bannerUrl,
            placeholder: (context, url) => CircularProgressIndicator(),
            errorWidget: (context, url, error) => Icon(Icons.error),
            fit: BoxFit.fill,
            width: context.width / 2,
            height: context.width / 2,
          ),
        ),
        // SizedBox(
        //   height: 8,
        // ),
        // DealTagline(tagline: tagLine),
      ],
    );
  }
}
