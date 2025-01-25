import 'dart:developer';

import 'package:squareone_community/constants/app_exports.dart';

class DiscountCard extends StatelessWidget {
  final String category, brandId;

  final Deal deal;

  const DiscountCard(
      {super.key,
      required this.category,
      required this.deal,
      required this.brandId});
  @override
  Widget build(BuildContext context) {
    if (deal.dealId == '') {
      return const SizedBox();
    }

    return GestureDetector(
      onTap: () {
        Navigator.push(
            context,
            MaterialPageRoute(
                builder: (context) => RedeemScreen(
                      deal: deal,
                      brandId: brandId,
                    )));
      },
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Container(
            margin: const EdgeInsets.symmetric(vertical: 15, horizontal: 15),
            height: context.height / 5,
            decoration: BoxDecoration(
              boxShadow: [
                BoxShadow(
                  color: Theme.of(context).colorScheme.onSecondary,
                  spreadRadius: 2,
                  offset: const Offset(5, 5),
                  blurRadius: 6,
                ),
              ],
              color: Theme.of(context).colorScheme.surface,
              borderRadius: BorderRadius.circular(10),
            ),
            width: context.width,
            child: Row(
              mainAxisSize: MainAxisSize.max,
              children: [
                SizedBox(
                  width: context.width / 1.6,
                  child: ClipRRect(
                    borderRadius: const BorderRadius.only(
                        topLeft: Radius.circular(10),
                        bottomLeft: Radius.circular(10)),
                    child: Image.network(
                      deal.picture,
                      fit: BoxFit.fill,
                    ),
                  ),
                ),
                const SizedBox(
                  width: 5,
                ),
                deal.type == 'discount'
                    ? DiscountTagline(tagline: deal.dealTagline)
                    : DealTagline(tagline: deal.dealTagline),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      deal.dealTitle,
                      style: AppTheme.darkText(
                          context: context, isBold: true, fontSize: 14),
                    ),
                    Text(
                      category,
                      style: AppTheme.darkText(
                          context: context, isBold: false, fontSize: 12),
                    ),
                  ],
                ),
                Text(
                  'At SquareOne',
                  style: AppTheme.redText(
                      isBold: true, fontSize: 14, context: context),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class DealTagline extends StatelessWidget {
  final String tagline;
  const DealTagline({super.key, required this.tagline});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(10, 10, 20, 10),
        child: Align(
          alignment: Alignment.topLeft,
          child: RichText(
            textAlign: TextAlign.start,
            text: TextSpan(
              children: tagline.split(' ').map((word) {
                final isKeyword =
                    word.toLowerCase() == 'free' || int.tryParse(word) != null;
                return TextSpan(
                  text: '$word ',
                  style: isKeyword
                      ? AppTheme.redText(
                          context: context,
                          fontSize: 23,
                          isBold: true,
                        )
                      : AppTheme.darkText(
                          fontSize: 23, isBold: true, context: context),
                  // ?    AppTheme.redText(
                  //     fontSize: 20, isBold: true, context: context)
                  // : AppTheme.darkText(
                  //     fontSize: 20, isBold: true, context: context),
                );
              }).toList(),
            ),
            overflow: TextOverflow.visible,
            softWrap: true,
          ),
        ),
      ),
    );
  }
}

class DiscountTagline extends StatelessWidget {
  final String tagline;
  const DiscountTagline({super.key, required this.tagline});

  @override
  Widget build(BuildContext context) {
    final List<String> discount = tagline.split(' ');
    return Padding(
      padding: const EdgeInsets.all(10),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            textAlign: TextAlign.end,
            discount[0],
            style:
                AppTheme.darkText(fontSize: 12, context: context, isBold: true),
          ),
          Text(
            textAlign: TextAlign.start,
            discount[1],
            style:
                AppTheme.redText(isBold: true, fontSize: 27, context: context),
          ),
          Text(
            discount[2].toUpperCase(),
            style: AppTheme.darkText(
              fontSize: 12,
              context: context,
              isBold: true,
            ),
          ),
        ],
      ),
    );
  }
}



