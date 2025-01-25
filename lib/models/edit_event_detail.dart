class EventDetail {
  final String userId;
  final String eventId;
  final bool liked;
  final bool going;

  EventDetail({
    required this.userId,
    required this.eventId,
    required this.liked,
    required this.going,
  });

  factory EventDetail.fromJson(Map<String, dynamic> json) {
    return EventDetail(
      userId: json['userId'],
      eventId: json['eventId'],
      liked: json['liked'],
      going: json['going'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'userId': userId,
      'eventId': eventId,
      'liked': liked,
      'going': going,
    };
  }
}