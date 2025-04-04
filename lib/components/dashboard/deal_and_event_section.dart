import 'package:squareone_community/constants/app_exports.dart';

class DealAndEventSection extends StatelessWidget {
  const DealAndEventSection({super.key});

  @override
  Widget build(BuildContext context) {
    return  Padding(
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
                          );
  }
}