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
                  : SingleChildScrollView(   keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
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
                                    height: context.height / 6.5,
                                    width: context.width / 2.25,
                                    decoration: BoxDecoration(
                                      gradient: LinearGradient(
                                          colors: [
                                            Color(0xFFF97116),
                                            Color(0xFFEF4643),
                                            Color(0xFFEF4643),
                                          ],
                                          begin: Alignment.topLeft,
                                          end: Alignment.bottomRight),
                                      color: Theme.of(context)
                                          .colorScheme
                                          .onPrimary,
                                      borderRadius: BorderRadius.circular(10),
                                    ),
                                    child: Padding(
                                      padding: const EdgeInsets.only(left: 23),
                                      child: Column(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          SizedBox(
                                            height: 32,
                                            child: Text(
                                              'All',
                                              style: AppTheme.whiteText(
                                                isBold: true,
                                                fontSize: 28,
                                                fontWeight: FontWeight.bold,
                                              ),
                                            ),
                                          ),
                                          SizedBox(
                                            height: 32,
                                            child: Text(
                                              'Deals',
                                              style: AppTheme.whiteText(
                                                isBold: true,
                                                fontSize: 28,
                                                fontWeight: FontWeight.bold,
                                              ),
                                            ),
                                          ),
                                          SizedBox(
                                            height: 3,
                                          ),
                                          Text(
                                            'Exclusive Offers',
                                            style: AppTheme.whiteText(
                                              isBold: true,
                                              fontSize: 12,
                                              fontWeight: FontWeight.normal,
                                            ),
                                          ),
                                        ],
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
                                    height: context.height / 6.5,
                                    width: context.width / 2.25,
                                    decoration: BoxDecoration(
                                      gradient: LinearGradient(
                                          colors: [
                                            Color(0xFFAA55F4),
                                            Color(0xFFAA55F4),
                                            Color(0xFFEA499C),
                                          ],
                                          begin: Alignment.topLeft,
                                          end: Alignment.bottomRight),
                                      color: Theme.of(context)
                                          .colorScheme
                                          .onPrimary,
                                      borderRadius: BorderRadius.circular(10),
                                    ),
                                    child: Padding(
                                      padding: const EdgeInsets.only(left: 23),
                                      child: Column(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          SizedBox(
                                            height: 32,
                                            child: Text(
                                              'All',
                                              style: AppTheme.whiteText(
                                                isBold: true,
                                                fontSize: 28,
                                                fontWeight: FontWeight.bold,
                                              ),
                                            ),
                                          ),
                                          SizedBox(
                                            height: 32,
                                            child: Text(
                                              'Events',
                                              style: AppTheme.whiteText(
                                                isBold: true,
                                                fontSize: 28,
                                                fontWeight: FontWeight.bold,
                                              ),
                                            ),
                                          ),
                                          SizedBox(
                                            height: 3,
                                          ),
                                          Text(
                                            'Latest Updates',
                                            style: AppTheme.whiteText(
                                              isBold: true,
                                              fontSize: 12,
                                              fontWeight: FontWeight.normal,
                                            ),
                                          ),
                                        ],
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
                                style: AppTheme.darkText(
                                    context: context, isBold: true),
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
                                  category: deal.category,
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
