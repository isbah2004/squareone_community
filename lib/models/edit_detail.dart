class EditDetail {
  final String id;
  final String userId;
  final String eventId;
  final bool liked;
  final bool going;

  EditDetail({
    required this.id,
    required this.userId,
    required this.eventId,
    required this.liked,
    required this.going,
  });

  factory EditDetail.fromJson(Map<String, dynamic> json) {
    return EditDetail(
      id: json['id'],
      userId: json['userId'],
      eventId: json['eventId'],
      liked: json['liked'],
      going: json['going'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'userId': userId,
      'eventId': eventId,
      'liked': liked,
      'going': going,
    };
  }
}