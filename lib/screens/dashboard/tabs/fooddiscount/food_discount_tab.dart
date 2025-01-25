import 'package:squareone_community/constants/app_exports.dart';

class FoodDiscountTab extends StatefulWidget {
  const FoodDiscountTab({super.key});

  @override
  State<FoodDiscountTab> createState() => _FoodDiscountTabState();
}

class _FoodDiscountTabState extends State<FoodDiscountTab> {
  final TextEditingController searchController = TextEditingController();
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<DealProvider>(context, listen: false).filterFoodBrands();
    });
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
          child: SingleChildScrollView(
        scrollDirection: Axis.vertical,
        child: Consumer<DealProvider>(builder: (context, provider, child) {
          return Column(
            children: [
              GreyBgField(
                controller: searchController,
                onChanged: provider.searchFoodDiscounts,
              ),
              const SizedBox(
                height: 20,
              ),
              AdsCarousel(),
              provider.foodBrands.isEmpty && provider.loading
                  ? Center(
                      child: CircularProgressIndicator(),
                    )
                  : provider.foodBrands.isEmpty && !provider.loading
                      ? Center()
                      : Column(
                          children: List.generate(
                            provider.searchedFoodDiscounts.length,
                            (j) {
                              final deal = provider.searchedFoodDiscounts[j];

                              return DiscountCard(
                                deal: deal,
                                category: deal.category,
                                brandId: deal.brandId,
                              );
                            },
                          ),
                        ),
            ],
          );
        }),
      ),),
    );
  }
}
