import 'package:squareone_community/constants/app_exports.dart';

class FoodDiscountTab extends StatelessWidget {
  const FoodDiscountTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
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
              Column(
                children: List.generate(
                  5,
                  (index) {
                    return Container(
                      margin: const EdgeInsets.symmetric(vertical: 15),
                      height: context.height / 6,
                      decoration: BoxDecoration(
                        color: Theme.of(context).colorScheme.inversePrimary,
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
                                'https://images.unsplash.com/photo-1726501602997-3a0fc988aa3b?w=800&auto=format&fit=crop&q=60&ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxzZWFyY2h8N3x8Zm9vZCUyMGltYWdlc3xlbnwwfDB8MHx8fDA%3D',
                                fit: BoxFit.fill,
                              ),
                            ),
                          ),
                          const SizedBox(
                            width: 15,
                          ),
                          Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Flat',
                                style: AppTheme.darkText(
                                    fontSize: 21,
                                    context: context,
                                    isBold: true),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                '25%',
                                style: AppTheme.redText(
                                    isBold: true, fontSize: 35),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                'off',
                                style: AppTheme.darkText(
                                  context: context,
                                  isBold: true,
                                  fontSize: 21,
                                ),
                              ),
                            ],
                          )
                        ],
                      ),
                    );
                  },
                ),
              )
            ],
          ),
        ),
      )),
    );
  }
}
