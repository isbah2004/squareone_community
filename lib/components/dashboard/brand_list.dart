import 'package:squareone_community/constants/app_exports.dart';
import 'package:cached_network_image/cached_network_image.dart';

class BrandList extends StatelessWidget {
  final List<Brand> brand;
  const BrandList({super.key, required this.brand});

  @override
  Widget build(BuildContext context) {
    return brand.isNotEmpty
        ? AutoScrollRow(
            scrollDuration: Duration(seconds: brand.length * 3),
            enableUserScroll: true,
            children: List.generate(brand.length, (index) {
              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                child: GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => BrandScreen(
                          brand: brand[index],
                        ),
                      ),
                    );
                  },
                  child: CircleAvatar(
                    backgroundColor: Theme.of(context).colorScheme.onPrimary,
                    radius: 35,
                    backgroundImage: CachedNetworkImageProvider(brand[index].logoImage),
                  ),
                ),
              );
            }),
          )
        : Container();
  }
}
