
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
        child: Consumer<DealProvider>(
          builder: (context,provider,child) {
            return Column(
              children: [
                 GreyBgField(controller: searchController,),
                const SizedBox(
                  height: 20,
                ),
                CarouselExample(),
                provider.foodBrands.isEmpty && provider.loading
                    ? Center(
                        child: CircularProgressIndicator(),
                      )
                    : provider.foodBrands.isEmpty && !provider.loading
                        ? Center()
                        : Column(
                            children: List.generate(
                              provider.foodBrands.length,
                              (i) {
                                final brand = provider.foodBrands[i];

                                return Column(
                                  children: List.generate(
                                    brand.deals.length,
                                    (j) {
                                      final deal = brand.deals[j];

                                      return DiscountCard(
                                        deal: deal,
                                        category: brand.category,
                                      );
                                    },
                                  ),
                                );
                              },
                            ),
                          ),
            
              ],
            );
          }
        ),
      )),
    );
  }
}
