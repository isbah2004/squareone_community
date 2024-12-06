import 'package:squareone_community/constants/app_exports.dart';
class DiscountCard extends StatelessWidget {
  final String imagePath, title;
  final int discount;
  final String? location;
  
  const DiscountCard({super.key, required this.imagePath, required this.discount, required this.title, required this.location});

  @override
  Widget build(BuildContext context) {
    return Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Container(
                            margin: const EdgeInsets.symmetric(vertical: 15),
                            height: context.height / 6,
                            decoration: BoxDecoration(
                              color:
                                  Theme.of(context).colorScheme.inversePrimary,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            width: context.width,
                            child: Row(
                              children: [
                                SizedBox(
                                  width: context.width / 1.8,
                                  child: ClipRRect(
                                    borderRadius: const BorderRadius.only(
                                        topLeft: Radius.circular(10),
                                        bottomLeft: Radius.circular(10)),
                                    child: Image.network(
imagePath,
                                      fit: BoxFit.fill,
                                    ),
                                  ),
                                ),
                                const SizedBox(
                                  width: 5,
                                ),
                                Padding(
                                  padding: const EdgeInsets.all(10),
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        textAlign: TextAlign.end,
                                        'FLAT',
                                        style: AppTheme.darkText(
                                            fontSize: 12,
                                            context: context,
                                            isBold: true),
                                      ),
                                      Text(
                                        textAlign: TextAlign.start,
                                        '$discount%',
                                        style: AppTheme.redText(
                                            isBold: true, fontSize: 27),
                                      ),
                                      Text(
                                        'OFF',
                                        style: AppTheme.darkText(
                                          fontSize: 12,
                                          context: context,
                                          isBold: true,
                                        ),
                                      ),
                                    ],
                                  ),
                                )
                              ],
                            ),
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                title,
                                style: AppTheme.darkText(
                                    context: context,
                                    isBold: true,
                                    fontSize: 14),
                              ),
                              Text(
                                location??'At SquareOne',
                                style: AppTheme.redText(
                                    isBold: true, fontSize: 14),
                              ),
                            ],
                          ),
                          const SizedBox(
                            height: 5,
                          ),
                          Container(
                            margin: const EdgeInsets.only(top: 2),
                            height: 3,
                            width: context.width,
                            color: const Color.fromARGB(79, 117, 117, 117),
                          ),
                        ],
                      );
                  }
}