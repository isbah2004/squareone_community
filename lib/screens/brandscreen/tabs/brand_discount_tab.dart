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
                        context: context, isBold: false, fontSize: 17),
                  ),
                ],
              ),
            ),
          ),
          ...List.generate(
            brand.deals.length,
            (index) => DiscountCard(
              
              deal: brand.deals[index],
              category: brand.category, brandId: brand.brandId,
            ),
          ),
        ],
      ),
    );
  }
}
