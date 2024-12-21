import 'package:squareone_community/constants/app_exports.dart';

// class BrandList extends StatefulWidget {
//   const BrandList({super.key});

//   @override
//   BrandListState createState() => BrandListState();
// }

// class BrandListState extends State<BrandList> {
//   final ScrollController _scrollController = ScrollController();
//   final List<String> companyLogos =

//   late Timer _timer;

//   @override
//   void initState() {
//     super.initState();
//     _startAutoScroll();
//   }

//   void _startAutoScroll() {
//     _timer = Timer.periodic(const Duration(milliseconds: 150), (timer) {
//       if (_scrollController.hasClients) {
//         double maxScrollExtent = _scrollController.position.maxScrollExtent;
//         double currentScrollPosition = _scrollController.position.pixels;

//         if (currentScrollPosition >= maxScrollExtent) {
//           _scrollController.jumpTo(0);
//         } else {
//           _scrollController.animateTo(
//             currentScrollPosition + 5,
//             duration: const Duration(milliseconds: 150),
//             curve: Curves.linear,
//           );
//         }
//       }
//     });
//   }

//   @override
//   void dispose() {
//     _timer.cancel();
//     _scrollController.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return GestureDetector(

//       child: SizedBox(
//         height: 120,
//         child: ListView.builder(
//           controller: _scrollController,
//           scrollDirection: Axis.horizontal,
//           itemCount: companyLogos.length,
//           itemBuilder: (context, index) {
//             ImageProvider image = NetworkImage(companyLogos[index]);
//             return GestureDetector(
//               onTap: () {
//                 log('Tapped on logo $index');
//               },
//               child: Padding(
//                 padding: const EdgeInsets.symmetric(horizontal: 8),
//                 child: CircleAvatar(
//                   backgroundColor: Theme.of(context).colorScheme.inversePrimary,
//                   radius: 35,
//                   backgroundImage: image,
//                 ),
//               ),
//             );
//           },
//         ),
//       ),
//     );
//   }
// }

class BrandList extends StatelessWidget {
  BrandList({super.key});

  final List<String> imageUrls = [
    'https://images.unsplash.com/photo-1620288627223-53302f4e8c74?w=800&auto=format&fit=crop&q=60&ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxzZWFyY2h8Mnx8bG9nb3xlbnwwfHwwfHx8MA%3D%3D',
    'https://images.unsplash.com/photo-1615915468538-0fbd857888ca?w=800&auto=format&fit=crop&q=60&ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxzZWFyY2h8M3x8bG9nb3xlbnwwfHwwfHx8MA%3D%3D',
    'https://images.unsplash.com/photo-1617566347924-ad5ebdaa014e?w=800&auto=format&fit=crop&q=60&ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxzZWFyY2h8OHx8bG9nb3xlbnwwfHwwfHx8MA%3D%3D',
    'https://images.unsplash.com/photo-1618836436067-3665afbc4ee9?w=800&auto=format&fit=crop&q=60&ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxzZWFyY2h8MTF8fGxvZ298ZW58MHx8MHx8fDA%3D',
    'https://images.unsplash.com/photo-1605152277138-359efd4a6862?w=800&auto=format&fit=crop&q=60&ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxzZWFyY2h8MTV8fGxvZ298ZW58MHx8MHx8fDA%3D',
    'https://images.unsplash.com/photo-1620288627223-53302f4e8c74?w=800&auto=format&fit=crop&q=60&ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxzZWFyY2h8Mnx8bG9nb3xlbnwwfHwwfHx8MA%3D%3D',
    'https://images.unsplash.com/photo-1615915468538-0fbd857888ca?w=800&auto=format&fit=crop&q=60&ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxzZWFyY2h8M3x8bG9nb3xlbnwwfHwwfHx8MA%3D%3D',
    'https://images.unsplash.com/photo-1617566347924-ad5ebdaa014e?w=800&auto=format&fit=crop&q=60&ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxzZWFyY2h8OHx8bG9nb3xlbnwwfHwwfHx8MA%3D%3D',
    'https://images.unsplash.com/photo-1618836436067-3665afbc4ee9?w=800&auto=format&fit=crop&q=60&ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxzZWFyY2h8MTF8fGxvZ298ZW58MHx8MHx8fDA%3D',
    'https://images.unsplash.com/photo-1605152277138-359efd4a6862?w=800&auto=format&fit=crop&q=60&ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxzZWFyY2h8MTV8fGxvZ298ZW58MHx8MHx8fDA%3D',
    'https://images.unsplash.com/photo-1620288627223-53302f4e8c74?w=800&auto=format&fit=crop&q=60&ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxzZWFyY2h8Mnx8bG9nb3xlbnwwfHwwfHx8MA%3D%3D',
    'https://images.unsplash.com/photo-1615915468538-0fbd857888ca?w=800&auto=format&fit=crop&q=60&ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxzZWFyY2h8M3x8bG9nb3xlbnwwfHwwfHx8MA%3D%3D',
    'https://images.unsplash.com/photo-1617566347924-ad5ebdaa014e?w=800&auto=format&fit=crop&q=60&ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxzZWFyY2h8OHx8bG9nb3xlbnwwfHwwfHx8MA%3D%3D',
    'https://images.unsplash.com/photo-1618836436067-3665afbc4ee9?w=800&auto=format&fit=crop&q=60&ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxzZWFyY2h8MTF8fGxvZ298ZW58MHx8MHx8fDA%3D',
    'https://images.unsplash.com/photo-1605152277138-359efd4a6862?w=800&auto=format&fit=crop&q=60&ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxzZWFyY2h8MTV8fGxvZ298ZW58MHx8MHx8fDA%3D',
    'https://images.unsplash.com/photo-1620288627223-53302f4e8c74?w=800&auto=format&fit=crop&q=60&ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxzZWFyY2h8Mnx8bG9nb3xlbnwwfHwwfHx8MA%3D%3D',
    'https://images.unsplash.com/photo-1615915468538-0fbd857888ca?w=800&auto=format&fit=crop&q=60&ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxzZWFyY2h8M3x8bG9nb3xlbnwwfHwwfHx8MA%3D%3D',
    'https://images.unsplash.com/photo-1617566347924-ad5ebdaa014e?w=800&auto=format&fit=crop&q=60&ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxzZWFyY2h8OHx8bG9nb3xlbnwwfHwwfHx8MA%3D%3D',
    'https://images.unsplash.com/photo-1618836436067-3665afbc4ee9?w=800&auto=format&fit=crop&q=60&ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxzZWFyY2h8MTF8fGxvZ298ZW58MHx8MHx8fDA%3D',
    'https://images.unsplash.com/photo-1605152277138-359efd4a6862?w=800&auto=format&fit=crop&q=60&ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxzZWFyY2h8MTV8fGxvZ298ZW58MHx8MHx8fDA%3D',
    'https://images.unsplash.com/photo-1620288627223-53302f4e8c74?w=800&auto=format&fit=crop&q=60&ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxzZWFyY2h8Mnx8bG9nb3xlbnwwfHwwfHx8MA%3D%3D',
    'https://images.unsplash.com/photo-1615915468538-0fbd857888ca?w=800&auto=format&fit=crop&q=60&ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxzZWFyY2h8M3x8bG9nb3xlbnwwfHwwfHx8MA%3D%3D',
    'https://images.unsplash.com/photo-1617566347924-ad5ebdaa014e?w=800&auto=format&fit=crop&q=60&ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxzZWFyY2h8OHx8bG9nb3xlbnwwfHwwfHx8MA%3D%3D',
    'https://images.unsplash.com/photo-1618836436067-3665afbc4ee9?w=800&auto=format&fit=crop&q=60&ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxzZWFyY2h8MTF8fGxvZ298ZW58MHx8MHx8fDA%3D',
    'https://images.unsplash.com/photo-1605152277138-359efd4a6862?w=800&auto=format&fit=crop&q=60&ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxzZWFyY2h8MTV8fGxvZ298ZW58MHx8MHx8fDA%3D',
  ];

  @override
  Widget build(BuildContext context) {
    return
        //  CarouselSlider(

        //   options: CarouselOptions(
        //     autoPlayCurve: Curves.fastEaseInToSlowEaseOut,
        //     autoPlayAnimationDuration: const Duration(milliseconds: 1500),
        //     height: 200,
        //     autoPlay: true,
        //     enlargeCenterPage: true,
        //     autoPlayInterval: const Duration(seconds: 3),
        //     aspectRatio: 16 / 8,
        //     viewportFraction: 1,
        //   ),
        //   items: imageUrls.map(
        //     (url) {
        //       return Builder(
        //         builder: (BuildContext context) {
        //           ImageProvider imageUrl = NetworkImage(url);
        //           return CircleAvatar(
        //             backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        //             radius: 35,

        //             backgroundImage: imageUrl,
        //           );
        //         },
        //       );
        //     },
        //   ).toList(),
        // );
        AutoScrollRow(
      scrollDuration:  Duration(seconds: imageUrls.length*3), // Customize scroll speed
      // Set to true for right-to-left scroll
      enableUserScroll: true,

      children: List.generate(imageUrls.length, (index) {
        ImageProvider imageUrl = NetworkImage(imageUrls[index]);
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
          child: GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) =>  BrandScreen(imageUrl: imageUrls[index],),
                ),
              );
            },
            child: CircleAvatar(
              backgroundColor: Theme.of(context).colorScheme.onPrimary,
              radius: 35,
              backgroundImage: imageUrl,
            ),
          ),
        );
      }),
    );
  }
}
