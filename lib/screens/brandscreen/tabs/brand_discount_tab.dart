import 'package:squareone_community/constants/app_exports.dart';

class BrandDiscountTab extends StatelessWidget {
  final Brand brand;
  const BrandDiscountTab({super.key, required this.brand});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: context.width,
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(20),
          topRight: Radius.circular(20),
        ),
        boxShadow: [
          BoxShadow(
            color: Theme.of(context)
                .colorScheme
                .onSecondary
                .withValues(alpha: 0.2),
            spreadRadius: 1,
            offset: const Offset(0, -5),
            blurRadius: 5,
          ),
        ],
      ),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 15, 20, 0),
            child: Align(
              alignment: Alignment.topLeft,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    textAlign: TextAlign.left,
                    brand.brandName,
                    style: AppTheme.darkText(
                        context: context, isBold: true, fontSize: 24),
                  ),
                  const SizedBox(
                    height: 5,
                  ),
                  Text(
                    textAlign: TextAlign.left,
                    brand.description,
                    style: AppTheme.darkText(
                        context: context, isBold: false, fontSize: 14),
                  ),
                ],
              ),
            ),
          ),
          Divider(
            height: 24,
            color: Theme.of(context).colorScheme.tertiaryFixedDim,
            indent: 10,
            endIndent: 10,
          ),
          brand.deals.isEmpty
              ? Padding(
                  padding: const EdgeInsets.only(top: 80),
                  child: NoData(),
                )
              : Column(
                  children: List.generate(
                    brand.deals.length,
                    (index) => DiscountCard(
                      deal: brand.deals[index],
                      brandId: brand.brandId,
                    ),
                  ),
                ),
        ],
      ),
    );
  }
}
