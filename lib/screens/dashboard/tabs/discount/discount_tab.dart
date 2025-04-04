import 'dart:io';
import 'package:squareone_community/constants/app_exports.dart';

class DiscountTab extends StatefulWidget {
  const DiscountTab({super.key});

  @override
  State<DiscountTab> createState() => _DiscountTabState();
}

class _DiscountTabState extends State<DiscountTab> {
  final TextEditingController searchController = TextEditingController();
  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (Platform.isIOS) {
        PushNotification.enableIOSNotifications();
      }
      PushNotification.requestNotificationPermission();
      PushNotification.startListeningForNewNotification(context);
      PushNotification.enableIOSNotifications();
      PushNotification.foregroundMessage();
      PushNotification.getToken();
      Provider.of<DealProvider>(context, listen: false)
          .fetchAllBrands(context: context);
      Provider.of<EventProvider>(context, listen: false)
          .fetchAllEvents(context: context);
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
      backgroundColor: Theme.of(context).colorScheme.surface,
      body: SafeArea(
        child: Consumer<DealProvider>(builder: (context, provider, child) {
          return provider.brands.isEmpty && provider.loading
              ? Center(
                  child: CircularProgressIndicator(),
                )
              : provider.brands.isEmpty && !provider.loading
                  ? NoData()
                  : SingleChildScrollView(
                      keyboardDismissBehavior:
                          ScrollViewKeyboardDismissBehavior.onDrag,
                      scrollDirection: Axis.vertical,
                      child: Column(
                        children: [
                          GreyBgField(
                            controller: searchController,
                            onChanged: provider.searchDiscounts,
                          ),
                          const SizedBox(
                            height: 20,
                          ),
                          AdsCarousel(),
                          DealAndEventSection(),
                          BrandList(
                            brand: provider.brands,
                          ),
                          Align(
                            alignment: Alignment.centerLeft,
                            child: Padding(
                              padding: const EdgeInsets.only(left: 15),
                              child: Text(
                                'Recommended Discounts',
                                style: AppTheme.darkText(
                                    fontSize: 16,
                                    context: context,
                                    isBold: true),
                              ),
                            ),
                          ),
                          Column(
                            children: List.generate(
                              provider.searchedDiscounts.length,
                              (j) {
                                final deal = provider.searchedDiscounts[j];

                                return DiscountCard(
                                  deal: deal,
                                  brandId: deal.brandId,
                                );
                              },
                            ),
                          ),
                        ],
                      ),
                    );
        }),
      ),
    );
  }
}
