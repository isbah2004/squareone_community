import 'dart:developer';

import 'package:squareone_community/constants/app_exports.dart';
import 'package:squareone_community/models/event.dart';

class EventProvider extends ChangeNotifier {
  GetStorage storage = GetStorage();
  final List<Event> _events = [];
  List<Event> _searchedEvents = [];
  List<Event> get searchedEvents => _searchedEvents;
  bool _loading = false;
  bool get loading => _loading;
  List<Event> get events => _events;
  final List<Event> _allEvents = [];
  List<Event> get allEvent => _allEvents;
  set loading(bool value) {
    _loading = value;
    notifyListeners();
  }

  void searchEvent(String query) {
    if (query.isEmpty) {
      _searchedEvents = events;
    } else {
      final suggestion = _events.where((event) {
        final title = event.title.toLowerCase();
        final input = query.toLowerCase();
        return title.contains(input);
      }).toList();
      _searchedEvents = suggestion;
    }
    notifyListeners();
  }

  Future<List<Event>> fetchAllEvents({required context}) async {
    final user = Provider.of<UserProvider>(context, listen: false).user!;

    if (_allEvents.isEmpty) {
      loading = false;
      try {
        final response = await Api.post(
          context: context,
          url: Url.event,
          body: {
            'userId': user.id,
          },
        );
        if (response.statusCode == 200) {
          final body = response.body;
          final Map<String, dynamic> data = jsonDecode(body);
          _events.clear();
          storage.write('eventData', data['data']);
          log(data['data'].toString());
          for (Map<String, dynamic> event in storage.read('eventData')) {
            if (event['id'].isNotEmpty) {
              _allEvents.add(Event.fromJson(event));
              if (DateTime.parse(event['end_date']).isAfter(DateTime.now())) {
                _events.add(Event.fromJson(event));
              }
            }
          }
          _searchedEvents = _events;
        }
        return _allEvents;
      } finally {
        loading = false;
        notifyListeners();
      }
    }
    return _allEvents;
  }
}
