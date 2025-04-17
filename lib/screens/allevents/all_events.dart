import 'package:squareone_community/components/dashboard/event_card.dart';
import 'package:squareone_community/constants/app_exports.dart';

class AllEventsScreen extends StatelessWidget {
  const AllEventsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:  AppBar(
        centerTitle: true,
        title: Text(
          'All Events',
          style: AppTheme.darkText(context: context, fontSize: 22,isBold: true),
        ),
        leading: IconButton(
            onPressed: () {
              if (Navigator.canPop(context)) {
                Navigator.pop(context);
              }
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (context) => DashboardScreen()),
                (route) => false,
              );
            },
            icon: Icon(
              Icons.arrow_back_ios,
              color: Theme.of(context).colorScheme.primary,
            )),
      ),
        backgroundColor: Theme.of(context).colorScheme.surface,
      body: Consumer<EventProvider>(
        builder: (context, provider, child) {
          return provider.events.isEmpty && provider.loading
              ? Center(
                  child: CircularProgressIndicator(),
                )
              : provider.events.isEmpty && !provider.loading
                  ? NoData()
                  : SingleChildScrollView(   keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
                    scrollDirection: Axis.vertical,
                    child: Column(
                        children: List.generate(
                          provider.events.length,
                          (j) {
                            final event = provider.events[j];
                    
                            return EventCard(
                              event: event,
                            );
                          },
                        ),
                      ),
                  );
        },
      ),
    );
  }
}
