import 'package:cached_network_image/cached_network_image.dart';
import 'package:squareone_community/constants/app_exports.dart';
import 'package:squareone_community/models/event.dart';

class EventScreen extends StatelessWidget {
  final Event event;
  const EventScreen({super.key, required this.event});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        height: context.height,
        width: context.width,
        color: Theme.of(context).colorScheme.surface,
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15),
            child: SingleChildScrollView(
              scrollDirection: Axis.vertical,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const ButtonBack(),
                  const SizedBox(
                    height: 40,
                  ),
                  Text(
                    event.title,
                    style: AppTheme.darkText(
                        context: context, fontSize: 24, isBold: true),
                  ),
                  const SizedBox(
                    height: 10,
                  ),
                  Text(
                    event.description,
                    style: AppTheme.darkText(context: context, fontSize: 16),
                  ),
                  SizedBox(
                    height: (event.activities.length / 2).ceil() *
                        (context.height / 4),
                    child: GridView(
                      shrinkWrap: true,
                      physics: NeverScrollableScrollPhysics(),
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisSpacing: 5,
                          mainAxisSpacing: 5,
                          crossAxisCount: 2),
                      children: List.generate(event.activities.length, (index) {
                        String url = event.activities[index];
                        return ClipRRect(
                          borderRadius: BorderRadius.circular(10),
                          child: SizedBox(
                            height: context.height / 4,
                            child: CachedNetworkImage(
                              imageUrl: url,
                              fit: BoxFit.fill,
                            ),
                          ),
                        );
                      }),
                    ),
                  ),
                  const SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Consumer<RedeemProvider>(
                          builder: (context, provider, child) {
                        return GestureDetector(
                          onTap: () {},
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
                                    'Going',
                                    style: AppTheme.whiteText(
                                        fontSize: 16,
                                        fontWeight: FontWeight.normal),
                                  ),
                          ),
                        );
                      }),
                      Consumer<DealProvider>(
                          builder: (context, provider, child) {
                        return GestureDetector(
                          onTap: () {
                            // Navigator.push(
                            //   context,
                            //   MaterialPageRoute(
                            //     builder: (context) => BrandScreen(
                            //       brand: provider.brands.firstWhere(
                            //           (brand) => brand.brandId == brandId),
                            //     ),
                            //   ),
                            // );
                          },
                          child: Container(
                            alignment: Alignment.center,
                            height: 50,
                            width: context.width / 2.7,
                            decoration: BoxDecoration(
                                color: Theme.of(context).colorScheme.onPrimary,
                                borderRadius: BorderRadius.circular(30)),
                            child: Text(
                              'Liked',
                              style: AppTheme.lightText(
                                context: context,
                                fontSize: 16,
                              ),
                            ),
                          ),
                        );
                      }),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
