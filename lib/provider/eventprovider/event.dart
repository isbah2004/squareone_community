import 'dart:developer';

import 'package:squareone_community/constants/app_exports.dart';
import 'package:squareone_community/models/event.dart';

class EventProvider extends ChangeNotifier {
  final List<Event> _events = [];
  List<Event> _searchedEvents = [];
  List<Event> get searchedEvents => _searchedEvents;
  bool _loading = false;
  bool get loading => _loading;
  List<Event> get events => _events;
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

  Future<List<Event>> fetchAllEvents() async {
   
    if (_events.isEmpty) { loading = false;
      try {
        final response = await Api.post(
          url: Url.event,
          body: {
            'userId': DataStore.userProfile().id.toString(),
          },
        );
        log(response.body);
        if (response.statusCode == 200) {
          final body = response.body;
          if (body != null) {
            final Map<String, dynamic> data = jsonDecode(body);
            _events.clear();
            for (Map<String, dynamic> event in data['data']) {
              if (!DateTime.parse(event['end_date']).isAfter(DateTime.now())) {
                _events.add(Event.fromJson(event));
              }
            }
          }
          _searchedEvents = _events;
        }
        return _events;
      } finally {
        loading = false;
        notifyListeners();
      }
    }
    return _events;
  }
}
