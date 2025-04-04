import 'package:squareone_community/constants/app_exports.dart';

class AdsCarousel extends StatelessWidget {
  const AdsCarousel({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Consumer<DealProvider>(
      builder: (context, provider, child) {
        if (provider.ads.isNotEmpty) {
          return Padding(
            padding: const EdgeInsets.only(bottom: 20),
            child: CarouselSlider(
              options: CarouselOptions(
                enableInfiniteScroll: true,
                autoPlayCurve: Curves.fastEaseInToSlowEaseOut,
                autoPlayAnimationDuration: const Duration(milliseconds: 1500),
                height: 200,
                autoPlay: true,
                enlargeCenterPage: true,
                autoPlayInterval: const Duration(seconds: 3),
                aspectRatio: 16 / 8,
                viewportFraction: 1,
              ),
              items: List.generate(
                provider.ads.length,
                (index) {
                  Ads ad = provider.ads[index];
                  return GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => RedeemScreen(
                            deal: provider.deals
                                .firstWhere((deal) => deal.dealId == ad.dealId),
                            brandId: ad.brandId,
                          ),
                        ),
                      );
                    },
                    child: Container(
                      width: context.width / 1.1,
                      margin: const EdgeInsets.symmetric(horizontal: 5.0),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        color: Theme.of(context).colorScheme.onPrimary,
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(10),
                        child: CachedNetworkImage(
                          imageUrl: ad.banner,
                          fit: BoxFit.fill,
                          placeholder: (context, url) => Container(
                            color: Colors.grey[300],
                          ),
                          errorWidget: (context, url, error) => Container(
                            color: Colors.redAccent,
                            child: const Center(child: Icon(Icons.error)),
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          );
        }
        return SizedBox();
      },
    );
  }
}
