import 'package:squareone_community/components/dashboard/event_card.dart';
import 'package:squareone_community/constants/app_exports.dart';
import 'package:squareone_community/models/event.dart';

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
      body: Consumer<EventProvider>(builder: (context, provider, child) {
        return SafeArea(
            child: provider.searchedEvents.isEmpty
                ? NoData()
                : SingleChildScrollView(
                    scrollDirection: Axis.vertical,
                    keyboardDismissBehavior:
                        ScrollViewKeyboardDismissBehavior.onDrag,
                    child: Column(
                      children: [
                        GreyBgField(
                          controller: searchController,
                          onChanged: provider.searchEvent,
                        ),
                        const SizedBox(
                          height: 20,
                        ),
                        AdsCarousel(),
                        Column(
                          children: List.generate(
                            provider.searchedEvents.length,
                            (index) {
                              Event event = provider.searchedEvents[index];
                              return EventCard(event: event);
                            },
                          ),
                        )
                      ],
                    ),
                  ));
      }),
    );
  }
}
