import 'package:squareone_community/constants/app_exports.dart';
import 'package:squareone_community/models/event.dart';
import 'package:squareone_community/models/notification.dart';
import 'package:squareone_community/models/notification_result.dart';
import 'package:squareone_community/screens/eventscreen/event_screen.dart';

class NotificationProvider extends ChangeNotifier {
  List<Deal> _deal = [];
  List<Deal> get deal => _deal;
  List<Event> _event = [];
  List<Event> get event => _event;

  List<NotificationModel> _notifications = [];

  List<NotificationModel> get notifications => _notifications;
  void fetchDeals(context) async {
    _deal = await Provider.of<DealProvider>(context, listen: false)
        .fetchAllBrands(context: context);
  }

  void fetchEvents(context) async {
    _event = await Provider.of<EventProvider>(context, listen: false)
        .fetchAllEvents(context: context);
  }

  Future<void> fetchNotifications(context) async {
    if (_notifications.isEmpty) {
      try {
        final response =
            await Api.get(context: context, url: Url.notifications);
        fetchDeals(context);
        fetchEvents(context);
        if (response.statusCode == 200) {
          final body = response.body;
          final Map<String, dynamic> data = jsonDecode(body);
          notifications.clear();
          for (var data in data['data']) {
            _notifications.add(
              NotificationModel.fromJson(
                data,
              ),
            );
          }
          _notifications = _notifications.reversed.toList();
          //  for (var event in _notifications.where((event) => event.type == 'event')) {
          //    log(event.eventId.toString());
          //  }
        }
      } catch (e) {
        Utils.showFailureFlushbar(
            context: context, message: 'Something went wrong');
      }
    }
  }

  void handleNavigation(
      {required NotificationModel notification, required context}) {
    bool dealExists = _deal.any((deal) => deal.dealId == notification.dealId);
    bool eventExists = _event.any((event) => event.id == notification.eventId);

    if (notification.type == 'deal') {
      if (dealExists) {
        Deal deal =
            _deal.firstWhere((deal) => deal.dealId == notification.dealId);
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) {
              return RedeemScreen(deal: deal, brandId: deal.brandId);
            },
          ),
        );
      } else {}
    } else if (notification.type == 'event') {
      if (eventExists) {
        Event event =
            _event.firstWhere((event) => event.id == notification.eventId);
        Navigator.push(context, MaterialPageRoute(builder: (context) {
          return EventScreen(event: event);
        }));
      } else {}
    } else {}
  }

  NotificationResult? getCurrentNotification({
    required NotificationModel notification,
    required BuildContext context,
  }) {
    if (notification.type == 'deal') {
      var dealExists = _deal.any((deal) => deal.dealId == notification.dealId);
      if (dealExists) {
        return NotificationResult(
          deal: _deal.firstWhere((deal) => deal.dealId == notification.dealId),
        );
      }
    } else if (notification.type == 'event') {
      var eventExists = _event.any((event) => event.id == notification.eventId);
      if (eventExists) {
        return NotificationResult(
          event: _event.firstWhere((event) => event.id == notification.eventId),
        );
      }
    }
    return null;
  }

  String getLogoImage(
      {required NotificationModel notification, required context}) {
    var dealExists = _deal.any((deal) => deal.dealId == notification.dealId);
    var eventExists = _event.any((event) => event.id == notification.eventId);

    if (notification.type == 'deal') {
      if (dealExists) {
        var deal =
            _deal.firstWhere((deal) => deal.dealId == notification.dealId);
        return deal.picture;
      } else {
        return '';
      }
    } else if (notification.type == 'event') {
      if (eventExists) {
        var event =
            _event.firstWhere((event) => event.id == notification.eventId);
        return event.banner;
      } else {
        return '';
      }
    } else {
      return '';
    }
  }
}
