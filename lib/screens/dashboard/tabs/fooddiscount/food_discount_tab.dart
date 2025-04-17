import 'package:squareone_community/constants/app_exports.dart';

class FoodDiscountTab extends StatefulWidget {
  const FoodDiscountTab({super.key});

  @override
  State<FoodDiscountTab> createState() => _FoodDiscountTabState();
}

class _FoodDiscountTabState extends State<FoodDiscountTab> {
  final TextEditingController searchController = TextEditingController();

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Consumer<DealProvider>(
          builder: (context,provider,child) {
            return provider.searchedFoodDiscounts.isEmpty && !provider.loading
                        ? NoData()
                        :  SingleChildScrollView(
              keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
              scrollDirection: Axis.vertical,
              child: Column(
                children: [
                  GreyBgField(
                    controller: searchController,
                    onChanged: provider.searchFoodDiscounts,
                  ),
                  const SizedBox(
                    height: 20,
                  ),
                  AdsCarousel(),
                  provider.searchedFoodDiscounts.isEmpty && provider.loading
                      ? Center(
                          child: CircularProgressIndicator(),
                        )
                      : Column(
                              children: List.generate(
                                provider.searchedFoodDiscounts.length,
                                (j) {
                                  final deal = provider.searchedFoodDiscounts[j];
                                  return DiscountCard(
                                    deal: deal,   brandId: deal.brandId,
                                  );
                                },
                              ),
                            ),
                ],
              ),
            );
          }
        ),
      ),
    );
  }
}
