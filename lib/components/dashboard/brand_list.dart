import 'dart:developer';

import 'package:squareone_community/constants/app_exports.dart';

class BrandList extends StatefulWidget {
  final List<Brand> brand;
  const BrandList({super.key, required this.brand});

  @override
  _BrandListState createState() => _BrandListState();
}

class _BrandListState extends State<BrandList> {
  @override
  Widget build(BuildContext context) {
    return widget.brand.isNotEmpty
        ? Padding(
            padding: const EdgeInsets.symmetric(vertical: 16),
            child: CarouselSlider(
              options: CarouselOptions(
                autoPlayCurve: Curves.linear,
                autoPlayAnimationDuration: const Duration(milliseconds: 2000),
                height: 70,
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
                              builder: (context) => BrandScreen(brand: brand)));
                    },
                    child: Container(
                      width: 70,
                      height: 70,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Theme.of(context).colorScheme.onPrimary,
                        image: DecorationImage(
                          image: CachedNetworkImageProvider(brand.logoImage),
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                  );
                },
              ).toList(),
            ),
          )
        : Container();
  }
}
