import 'package:squareone_community/constants/app_exports.dart';

class BrandList extends StatefulWidget {
  final List<Brand> brand;
  const BrandList({super.key, required this.brand});

  @override
  State<BrandList> createState() => _BrandListState();
}

class _BrandListState extends State<BrandList> {
  @override
  Widget build(BuildContext context) {
    return widget.brand.isNotEmpty
        ? CarouselSlider(
            options: CarouselOptions(
              height: 100,
              autoPlayCurve: Curves.linear,
              autoPlayAnimationDuration: const Duration(milliseconds: 2000),
              autoPlay: true,
              enlargeCenterPage: false,
              autoPlayInterval: const Duration(seconds: 2),
              aspectRatio: 16 / 8,
              viewportFraction: 0.23,
              scrollDirection: Axis.horizontal,
              enableInfiniteScroll: true,
            ),
            items: widget.brand.map(
              (brand) {
                return GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => BrandScreen(brand: brand),
                      ),
                    );
                  },
                  child: Container(
                    height: 65,
                    width: 65,
                    decoration: BoxDecoration(
                      boxShadow: [
                        BoxShadow(
                          color: Theme.of(context).colorScheme.onSecondary,
                          spreadRadius: 1,
                          offset: const Offset(5, 5),
                          blurRadius: 5,
                        ),
                      ],
                      shape: BoxShape.circle,
                      color: Theme.of(context).colorScheme.onPrimary,
                      image: DecorationImage(
                        image: CachedNetworkImageProvider(brand.logoImage),
                        fit: BoxFit.contain,
                      ),
                    ),
                  ),
                );
              },
            ).toList(),
          )
        : SizedBox();
  }
}
