import 'dart:developer';
import 'dart:io';

import 'package:squareone_community/constants/app_exports.dart';
import 'package:squareone_community/screens/alldeals/all_deals.dart';
import 'package:squareone_community/screens/allevents/all_events.dart';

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
        ..fetchAllBrands()
        ..fetchAds();
      Provider.of<EventProvider>(context, listen: false).fetchAllEvents();
   
    });
  }

  List<Deal> deals = [];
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
        child: SingleChildScrollView(
          scrollDirection: Axis.vertical,
          child: Consumer<DealProvider>(builder: (context, provider, child) {
            return Column(
              children: [
                GreyBgField(
                  controller: searchController,
                  onChanged: provider.searchDiscounts,
                ),
                const SizedBox(
                  height: 20,
                ),
                AdsCarousel(),
                const SizedBox(
                  height: 20,
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 15),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      GestureDetector(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => AllDealsScreen(),
                            ),
                          );
                        },
                        child: Container(
                          height: context.height / 9,
                          width: context.width / 2.25,
                          decoration: BoxDecoration(
                            color: Theme.of(context).colorScheme.onPrimary,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(10),
                            child: Image.asset(
                              'assets/images/all_deals.jpg',
                              fit: BoxFit.fill,
                            ),
                          ),
                        ),
                      ),
                      GestureDetector(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => AllEventsScreen(),
                            ),
                          );
                        },
                        child: Container(
                          height: context.height / 9,
                          width: context.width / 2.25,
                          decoration: BoxDecoration(
                            color: Theme.of(context).colorScheme.onPrimary,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(10),
                            child: Image.asset(
                              'assets/images/all_events.jpg',
                              fit: BoxFit.fill,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                BrandList(
                  brand: provider.brands,
                ),
                Align(
                  alignment: Alignment.centerLeft,
                  child: Padding(
                    padding: const EdgeInsets.only(left: 15),
                    child: Text(
                      'Recommended Discounts',
                      style: AppTheme.darkText(context: context, isBold: true),
                    ),
                  ),
                ),
                provider.brands.isEmpty && provider.loading
                    ? Center(
                        child: CircularProgressIndicator(),
                      )
                    : provider.brands.isEmpty && !provider.loading
                        ? Center()
                        : Column(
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
              ],
            );
          }),
        ),
      ),
    );
  }
}
