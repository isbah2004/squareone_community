import 'package:squareone_community/constants/app_exports.dart';
import 'package:squareone_community/models/event.dart';
import 'package:squareone_community/screens/eventscreen/event_screen.dart';

class EventCard extends StatelessWidget {

  final Event event;

  const EventCard(
      {super.key,

      required this.event,
});
  @override
  Widget build(BuildContext context) {
    if (event.id == '') {
      return const SizedBox();
    }

    return GestureDetector(
      onTap: () {
        Navigator.push(
            context,
            MaterialPageRoute(
                builder: (context) => EventScreen(event: event,
                     
                    ),),);
      },
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Container(
            margin: const EdgeInsets.symmetric(vertical: 15, horizontal: 15),
            height: context.height / 6,
            decoration: BoxDecoration(
              boxShadow: [
                BoxShadow(
                  color: Theme.of(context).colorScheme.onSecondary,
                  spreadRadius: 2,
                  offset: const Offset(5, 5),
                  blurRadius: 6,
                ),
              ],
              color: Theme.of(context).colorScheme.surface,
              borderRadius: BorderRadius.circular(10),
            ),
            width: context.width,
            child: Row(
              mainAxisSize: MainAxisSize.max,
              children: [
                SizedBox(
                  width: context.width / 1.8,
                  child: ClipRRect(
                    borderRadius: const BorderRadius.only(
                        topLeft: Radius.circular(10),
                        bottomLeft: Radius.circular(10)),
                    child: Image.network(
                      event.banner,
                      fit: BoxFit.fill,
                    ),
                  ),
                ),
                
               
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      event.title,
                      style: AppTheme.darkText(
                          context: context, isBold: true, fontSize: 14),
                    ),
                    Text(
                      event.endDate.toString(),
                      style: AppTheme.darkText(
                          context: context, isBold: false, fontSize: 12),
                    ),
                  ],
                ),
                Text(
                  'At SquareOne',
                  style: AppTheme.redText(
                      isBold: true, fontSize: 14, context: context),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
