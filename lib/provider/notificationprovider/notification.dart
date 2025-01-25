import 'dart:developer';

import 'package:squareone_community/constants/app_exports.dart';
import 'package:squareone_community/models/event.dart';
import 'package:squareone_community/models/notification.dart';
import 'package:squareone_community/screens/eventscreen/event_screen.dart';

class NotificationProvider extends ChangeNotifier {
  List<Deal> _deal = [];
  List<Deal> get deal => _deal;
  List<Event> _event = [];
  List<Event> get event => _event;

  final List<NotificationModel> _notifications = [];

  List<NotificationModel> get notifications => _notifications;
  void fetchDeals(context) async {
    _deal = await Provider.of<DealProvider>(context, listen: false)
        .fetchAllBrands();
  }

  void fetchEvents(context) async {
    _event = await Provider.of<EventProvider>(context, listen: false)
        .fetchAllEvents();
  }

  Future<void> fetchNotifications(context) async {
    try {
      final response = await Api.get(url: Url.notifications);
      fetchDeals(context);
      fetchEvents(context);
      if (response.statusCode == 200) {
        final body = response.body;
        if (body != null) {
          final Map<String, dynamic> data = jsonDecode(body);
          notifications.clear();
          for (var data in data['data']) {
            _notifications.add(NotificationModel.fromJson(
              data,
            ));
          }
        }
      }
    } catch (e) {
      Utils.showFailureFlushbar(
          context: context, message: 'Something went wrong');
    } finally {}
  }

void  handleNavigation(
      {
      required NotificationModel notification,
      
      required context}) {
    var dealExists = _deal.any((deal) => deal.dealId == notification.dealId);
    var eventExists = _event.any((event) => event.id == notification.eventId);

    if (notification.type == 'deal') {
      if (dealExists) {
       
        var deal =
            _deal.firstWhere((deal) => deal.dealId == notification.dealId);
        Navigator.push(context, MaterialPageRoute(builder: (context) {
          return RedeemScreen(deal: deal, brandId: deal.brandId);
        }));
      } else {}
    } else if (notification.type == 'event') {
      if (eventExists) {
        var event =
            _event.firstWhere((event) => event.id == notification.eventId);
        Navigator.push(context, MaterialPageRoute(builder: (context) {
          return EventScreen(event: event);
        }));
      } else {}
    } else {}
  }
void  getLogoImage(
      {
      required NotificationModel notification,
      
      required context}) {
    var dealExists = _deal.any((deal) => deal.dealId == notification.dealId);
    var eventExists = _event.any((event) => event.id == notification.eventId);

    if (notification.type == 'deal') {
      if (dealExists) {
       
        var deal =
            _deal.firstWhere((deal) => deal.dealId == notification.dealId);
        Navigator.push(context, MaterialPageRoute(builder: (context) {
          return RedeemScreen(deal: deal, brandId: deal.brandId);
        }));
      } else {}
    } else if (notification.type == 'event') {
      if (eventExists) {
        var event =
            _event.firstWhere((event) => event.id == notification.eventId);
        Navigator.push(context, MaterialPageRoute(builder: (context) {
          return EventScreen(event: event);
        }));
      } else {}
    } else {}
  }
}
