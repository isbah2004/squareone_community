import 'package:squareone_community/constants/app_exports.dart';

class NoData extends StatelessWidget {
  const NoData({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Icon(
        Icons.content_paste_off,
        size: 150,
        color: Theme.of(context).colorScheme.tertiaryFixedDim,
      ),
    );
  }
}
