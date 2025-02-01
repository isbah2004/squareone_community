import 'dart:developer';

import 'package:squareone_community/constants/app_exports.dart';
import 'package:squareone_community/models/edit_event_detail.dart';

class EventDetailProvider extends ChangeNotifier {
  bool _goingLoading = false;
  bool _likedLoading = false;

  bool get goingLoading => _goingLoading;
  bool get likedLoading => _likedLoading;

  set goingLoading(bool value) {
    _goingLoading = value;
    notifyListeners();
  }

  set likedLoading(bool value) {
    _likedLoading = value;
    notifyListeners();
  }
  bool _going = false;
  bool _liked = false;

  bool get going => _going;
  bool get liked => _liked;

  set going(bool value) {
    _going = value;
    notifyListeners();
  }
setGoingStatus(){
  _going = !_going;
  notifyListeners();
}
setLikedStatus(){
  _liked = !_liked;
  notifyListeners();
}
  set liked(bool value) {
    _liked = value;
    notifyListeners();
  }

  setGoing(
      {required bool going, required bool liked, required String eventId,required context})async {
    goingLoading = true;
    EventDetail eventDetail = EventDetail(
        userId: DataStore.userProfile().id,
        eventId: eventId,
        liked: liked,
        going: !going);
    try {
      final Response response = await
          Api.post(context: context,url: Url.editEvent, body: eventDetail.toJson());setGoingStatus();
      if (response.statusCode != 200) {
       
        Utils.showFailureFlushbar(context: context, message: 'Failed to update status');
      }
    
    } catch (e) {
      log(e.toString());
      Utils.showFailureFlushbar(context: context, message: 'An unknown error occured');
    } finally {
      goingLoading = false;
    
    }
  }
  setLiked(
      {required bool going, required bool liked, required String eventId,required context})async {
    likedLoading = true;
    EventDetail eventDetail = EventDetail(
        userId: DataStore.userProfile().id,
        eventId: eventId,
        liked: !liked,
        going: going);
    try {
      final Response response = await
          Api.post(context: context,url: Url.editEvent, body: eventDetail.toJson());setLikedStatus();
      if (response.statusCode != 200) {
        
        Utils.showFailureFlushbar(context: context, message: 'Failed to update status');
      }
      
    } catch (e) {
      Utils.showFailureFlushbar(context: context, message: 'An unknown error occured');
    } finally {
      likedLoading = false;
      notifyListeners();
    }
  }
}
