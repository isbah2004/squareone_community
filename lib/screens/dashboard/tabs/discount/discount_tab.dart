import 'package:squareone_community/constants/app_exports.dart';

class DiscountTab extends StatefulWidget {
  const DiscountTab({super.key});

  @override
  State<DiscountTab> createState() => _DiscountTabState();
}

class _DiscountTabState extends State<DiscountTab> {
  final TextEditingController searchController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.surface,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15),
          child: SingleChildScrollView(
            scrollDirection: Axis.vertical,
            child: Column(
              children: [
                TextFormField(
                  decoration: InputDecoration(
                    filled: true,
                    fillColor: Colors.grey[300],
                    prefixIcon: const Icon(Icons.search),
                    hintText: 'Search Discounts',
                    border: OutlineInputBorder(
                      borderSide: BorderSide.none,
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                ),
                const SizedBox(
                  height: 20,
                ),
                CarouselExample(),
                const SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      height: context.height / 8,
                      width: context.width / 2.25,
                      decoration: BoxDecoration(
                        color: Theme.of(context).colorScheme.inversePrimary,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(10),
                        child: Image.network(
                          'https://images.unsplash.com/photo-1732494644033-fedc311f0442?w=800&auto=format&fit=crop&q=60&ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxmZWF0dXJlZC1waG90b3MtZmVlZHwxNnx8fGVufDB8fHx8fA%3D%3D',
                          fit: BoxFit.fill,
                        ),
                      ),
                    ),
                    Container(
                      height: context.height / 8,
                      width: context.width / 2.25,
                      decoration: BoxDecoration(
                        color: Theme.of(context).colorScheme.inversePrimary,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(10),
                        child: Image.network(
                          'https://images.unsplash.com/photo-1732468170768-4ae7fe38376b?w=800&auto=format&fit=crop&q=60&ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxmZWF0dXJlZC1waG90b3MtZmVlZHw3MHx8fGVufDB8fHx8fA%3D%3D',
                          fit: BoxFit.fill,
                        ),
                      ),
                    ),
                  ],
                ),
                const BrandList(),
                Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    'Recommended Discounts',
                    style: AppTheme.darkText(context: context, isBold: true),
                  ),
                ),
                Column(
                  children: List.generate(
                    2,
                    (index) {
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
                                      'https://images.unsplash.com/photo-1506915925765-ed31516b9080?w=800&auto=format&fit=crop&q=60&ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxzZWFyY2h8M3x8cGVyZnVtZXxlbnwwfDB8MHx8fDA%3D',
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
                                        '25%',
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
                                'KFC',
                                style: AppTheme.darkText(
                                    context: context,
                                    isBold: true,
                                    fontSize: 14),
                              ),
                              Text(
                                'At SquareOne',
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
                    },
                  ),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
