import 'dart:developer';

import 'package:squareone_community/constants/app_exports.dart';
import 'package:squareone_community/models/event.dart';



class EventProvider extends ChangeNotifier {
  final List<Event> _events = []; 
  bool _loading = false;
  bool get loading => _loading;
  List<Event> get events => _events;
  set loading (bool value){
    _loading = value;
    notifyListeners();
  }
  Future<void> fetchAllEvents() async {
loading = false;
    try {
      final response = await Api.post(url: Url.event, body: {'userId':DataStore.userProfile().id.toString(),},);
      log(response.body);
      if (response.statusCode == 200) {
        final body = response.body;
        if (body != null) {
          final Map<String, dynamic> data = jsonDecode(body);
          _events.clear();
          for (Map<String,dynamic> event in data['data']) { 
          if(!DateTime.parse(event['end_date']).isAfter(DateTime.now()) ){_events.add(Event.fromJson(event)); }
          }
        }
      }
    } finally {
      loading = false;
      notifyListeners();
    }
  }
}