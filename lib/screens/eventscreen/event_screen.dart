import 'package:squareone_community/constants/app_exports.dart';
import 'package:squareone_community/models/event.dart';
import 'package:squareone_community/provider/eventprovider/event_detail.dart';

class EventScreen extends StatefulWidget {
  final Event event;
  const EventScreen({super.key, required this.event});

  @override
  State<EventScreen> createState() => _EventScreenState();
}

class _EventScreenState extends State<EventScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final provider = Provider.of<EventDetailProvider>(context, listen: false);
      provider.going = widget.event.going;
      provider.liked = widget.event.liked;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.surface,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 20),
          child: SingleChildScrollView(
            scrollDirection: Axis.vertical,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const ButtonBack(),
                const SizedBox(height: 20),
                Text(
                  widget.event.title,
                  style: AppTheme.darkText(
                    context: context,
                    fontSize: 24,
                    isBold: true,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  widget.event.description,
                  style: AppTheme.darkText(
                    context: context,
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 20),
                Row(
                  children: [
                    const Icon(Icons.calendar_month_outlined, size: 20),
                    const SizedBox(width: 8),
                    Text(
                      formatDate(widget.event.startDate),
                      style: AppTheme.darkText(context: context, fontSize: 14),
                    ),
                    const SizedBox(width: 8),
                    const Text(' - ', style: TextStyle(fontSize: 18)),
                    const SizedBox(width: 8),
                    Text(
                      formatDate(widget.event.endDate),
                      style: AppTheme.darkText(context: context, fontSize: 14),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: widget.event.activities.length,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisSpacing: 10,
                    mainAxisSpacing: 10,
                    crossAxisCount: 2,
                    childAspectRatio: 1,
                  ),
                  itemBuilder: (context, index) {
                    final url = widget.event.activities[index];
                    return GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => ImageViewer(
                              imageUrls: widget.event.activities,
                              initialIndex: index,
                            ),
                          ),
                        );
                      },
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(15),
                        child: CachedNetworkImage(
                          imageUrl: url,
                          fit: BoxFit.cover,
                          placeholder: (context, url) => Container(
                            color: Colors.grey[300],
                          ),
                          errorWidget: (context, url, error) => Container(
                            color: Colors.redAccent,
                            child: const Center(child: Icon(Icons.error)),
                          ),
                        ),
                      ),
                    );
                  },
                ),
                const SizedBox(height: 20),
                widget.event.endDate.isBefore(DateTime.now())
                    ? const SizedBox()
                    : Consumer<EventDetailProvider>(
                        builder: (context, provider, child) {
                          return Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              GestureDetector(
                                onTap: () {
                                  provider.setGoing(
                                    going: widget.event.going,
                                    liked: widget.event.liked,
                                    eventId: widget.event.id,
                                    context: context,
                                  );
                                },
                                child: Container(
                                  alignment: Alignment.center,
                                  height: 40,
                                  width: context.width / 2.7,
                                  decoration: BoxDecoration(
                                    color: AppTheme.red,
                                    borderRadius: BorderRadius.circular(30),
                                  ),
                                  child: provider.goingLoading
                                      ? const CircularProgressIndicator(
                                          color: Colors.white,
                                        )
                                      : Padding(
                                          padding:
                                              const EdgeInsets.only(left: 25),
                                          child: Row(
                                            children: [
                                              Icon(
                                                provider.going
                                                    ? Icons.check
                                                    : Icons.cancel,
                                                size: 20,
                                                color: AppTheme.white,
                                              ),
                                              const SizedBox(width: 10),
                                              Text(
                                                'Going',
                                                style: AppTheme.whiteText(
                                                  fontSize: 16,
                                                  fontWeight: FontWeight.normal,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                ),
                              ),
                              GestureDetector(
                                onTap: () {
                                  provider.setLiked(
                                    going: widget.event.going,
                                    liked: widget.event.liked,
                                    eventId: widget.event.id,
                                    context: context,
                                  );
                                },
                                child: Container(
                                  alignment: Alignment.center,
                                  height: 40,
                                  width: context.width / 2.7,
                                  decoration: BoxDecoration(
                                    color:
                                        Theme.of(context).colorScheme.onPrimary,
                                    borderRadius: BorderRadius.circular(30),
                                  ),
                                  child: provider.likedLoading
                                      ? CircularProgressIndicator(
                                          color: AppTheme.red,
                                        )
                                      : Padding(
                                          padding:
                                              const EdgeInsets.only(left: 25),
                                          child: Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.start,
                                            children: [
                                              Icon(
                                                provider.liked
                                                    ? Icons.check
                                                    : Icons.cancel,
                                                size: 20,
                                              ),
                                              const SizedBox(width: 10),
                                              Text(
                                                'Liked',
                                                style: AppTheme.lightText(
                                                  context: context,
                                                  fontSize: 18,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                ),
                              ),
                            ],
                          );
                        },
                      ),
                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

String formatDate(DateTime date) {
  const months = [
    'Jan',
    'Feb',
    'Mar',
    'Apr',
    'May',
    'Jun',
    'Jul',
    'Aug',
    'Sep',
    'Oct',
    'Nov',
    'Dec'
  ];
  return "${months[date.month - 1]} ${date.day.toString().padLeft(2, '0')}, ${date.year}";
}
