import 'package:squareone_community/models/brand.dart';
import 'package:squareone_community/models/event.dart';

class NotificationResult {
  final Deal? deal;
  final Event? event;

  NotificationResult({this.deal, this.event})
      : assert(deal != null || event != null, 'Either deal or event must be non-null');
}