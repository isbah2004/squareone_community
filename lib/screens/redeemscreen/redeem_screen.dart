import 'dart:developer';

import 'package:squareone_community/constants/app_exports.dart';

class RedeemScreen extends StatelessWidget {
  final Deal deal;
  final String? brandId;
  final bool? isRedeemed;
  const RedeemScreen(
      {super.key, required this.deal, this.brandId, this.isRedeemed});

  @override
  Widget build(BuildContext context) {
    log(deal.code);
    return Scaffold(
      body: Container(
        height: context.height,
        width: context.width,
        decoration: BoxDecoration(
          image: DecorationImage(
            fit: BoxFit.cover,
            image: CachedNetworkImageProvider(deal.banner),
            colorFilter: ColorFilter.mode(
                Colors.black.withValues(alpha: 0.3), BlendMode.darken),
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                const ButtonBack(),
                const SizedBox(
                  height: 40,
                ),
                SizedBox(
                  width: context.width,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      CircleAvatar(
                        radius: 30,
                        backgroundColor: Theme.of(context).colorScheme.surface,
                        child: ClipOval(
                          child: CachedNetworkImage(
                            imageUrl: deal.picture,
                            placeholder: (context, url) =>
                                CircularProgressIndicator(
                              color: Colors.white,
                            ), // Loader
                            errorWidget: (context, url, error) => Icon(
                              Icons.error,
                              color: Colors.red,
                            ), // Fallback
                            fit: BoxFit.fill,
                            width: 60, // Ensures proper cropping
                            height: 60,
                          ),
                        ),
                      ),
                      const SizedBox(
                        width: 15,
                      ),
                      Flexible(
                        child: Text(
                          deal.dealTitle,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                          textAlign: TextAlign.end,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(
                  height: 20,
                ),
                Container(
                  width: context.width,
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.5),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          deal.dealTagline,
                          style: AppTheme.blackText(
                              fontSize: 20, fontWeight: FontWeight.w600),
                        ),
                        Text(
                          deal.dealDescription,
                          style: AppTheme.blackText(
                              fontWeight: FontWeight.w400, fontSize: 16),
                        ),
                      ],
                    ),
                  ),
                ),
                const Spacer(),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    isRedeemed == false || isRedeemed == null
                        ? Consumer<RedeemProvider>(
                            builder: (context, provider, child) {
                              return GestureDetector(
                                onTap: () {
                                  showModalBottomSheet(
                                    context: context,
                                    builder: (context) {
                                      return RedeemBottomSheet(
                                          code: deal.code,
                                          dealId: deal.dealId,
                                          brandId: deal.brandId);
                                    },
                                  );
                                },
                                child: Container(
                                  alignment: Alignment.center,
                                  height: 50,
                                  width: context.width / 2.7,
                                  decoration: BoxDecoration(
                                      color: AppTheme.red,
                                      borderRadius: BorderRadius.circular(30)),
                                  child: provider.loading
                                      ? CircularProgressIndicator(
                                          color: Colors.white,
                                        )
                                      : Text(
                                          'Redeem',
                                          style: AppTheme.whiteText(
                                              fontSize: 16,
                                              fontWeight: FontWeight.normal),
                                        ),
                                ),
                              );
                            },
                          )
                        : SizedBox(),
                    Consumer<DealProvider>(builder: (context, provider, child) {
                      return GestureDetector(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => BrandScreen(
                                brand: provider.brands.firstWhere(
                                    (brand) => brand.brandId == brandId),
                              ),
                            ),
                          );
                        },
                        child: Container(
                          alignment: Alignment.center,
                          height: 50,
                          width: context.width / 2.7,
                          decoration: BoxDecoration(
                              color: AppTheme.white,
                              borderRadius: BorderRadius.circular(30)),
                          child: Text(
                            'All offers',
                            style: AppTheme.blackText(fontSize: 16),
                          ),
                        ),
                      );
                    }),
                  ],
                ),
                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
