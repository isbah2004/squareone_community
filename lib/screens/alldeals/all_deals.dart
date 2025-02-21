import 'package:squareone_community/constants/app_exports.dart';
class AllDealsScreen extends StatelessWidget {
  const AllDealsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:  AppBar(
        centerTitle: true,
        title: Text(
          'All Deals',
          style: AppTheme.darkText(context: context, fontSize: 22,isBold: true),
        ),
        leading: IconButton(
            onPressed: () {
              if (Navigator.canPop(context)) {
                Navigator.pop(context);
              }
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (context) => DashboardScreen()),
                (route) => false,
              );
            },
            icon: Icon(
              Icons.arrow_back_ios,
              color: Theme.of(context).colorScheme.primary,
            )),
      ),
      backgroundColor: Theme.of(context).colorScheme.surface,
      body: 
      Consumer<DealProvider>(builder: (context,provider,child){
        return    provider.brands.isEmpty && provider.loading
                    ? Center(
                        child: CircularProgressIndicator(),
                      )
                    : provider.brands.isEmpty && !provider.loading
                        ? Center()
                        : SingleChildScrollView(scrollDirection: Axis.vertical,
                        keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
                          child: Column(
                              children: List.generate(
                                provider.searchedDiscounts.length,
                                (j) {
                                  final deal = provider.searchedDiscounts[j];
                          
                                  return DiscountCard(
                                    deal: deal,
                                    category: deal.category,
                                    brandId: deal.brandId,
                                  );
                                },
                              ),
                            ),
                        );
      },),
    );
  }
}