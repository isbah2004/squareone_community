import 'package:squareone_community/components/dashboard/event_card.dart';
import 'package:squareone_community/constants/app_exports.dart';
import 'package:squareone_community/models/event.dart';
import 'package:squareone_community/provider/eventprovider/event.dart';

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
      body: Consumer<EventProvider>(
        builder: (context,provider,child) {
          return SafeArea(
              child: SingleChildScrollView(
            scrollDirection: Axis.vertical,
            child: Column(
              children: [
                GreyBgField(
                  controller: searchController,
                ),
                AdsCarousel(),
                Column(
                  children: List.generate(
                    provider.events.length,
                    (index) {
                      Event event = provider.events[index];
                      return EventCard(event: event);
                    },
                  ),
                )
              ],
            ),
          ));
        }
      ),
    );
  }
}
