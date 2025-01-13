import 'package:squareone_community/constants/app_exports.dart';

class EventsTab extends StatefulWidget {
  const EventsTab({super.key});

  @override
  State<EventsTab> createState() => _EventsTabState();
}

class _EventsTabState extends State<EventsTab> {
  final TextEditingController searchController = TextEditingController();
  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
          child: SingleChildScrollView(
        scrollDirection: Axis.vertical,
        child: Column(
          children: [
            GreyBgField(
              controller: searchController,
            ),
            const SizedBox(
              height: 20,
            ),
            CarouselExample(),
            Column(
              children: List.generate(
                5,
                (index) {
                  return DiscountCard(
                    category: 'Clothing',
                    deal: Deal(
                      banner: '',
                      dealDescription: '',
                      dealId: '',
                      dealTagline: '',
                      dealTitle: '',
                      createdAt: DateTime.now(),
                      startDate: DateTime.now(),
                      endDate: DateTime.now(),
                      picture: '',
                      category: '',
                      type: '',
                    ),
                  );
                },
              ),
            )
          ],
        ),
      )),
    );
  }
}
