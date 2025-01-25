class NotificationModel {
  final String id;
  final String title;
  final String description;
  final String type;
  final String? dealId;
  final String? eventId;

  NotificationModel({
    required this.id,
    required this.title,
    required this.description,
    required this.type,
    this.dealId,
    this.eventId,
  });

  factory NotificationModel.fromJson(Map<String, dynamic> json) {
    return NotificationModel(
      id: json['id'] ?? '',
      title: json['title'] ?? '',
      description: json['description'] ?? '',
      type: json['type'] ?? '',
      dealId: json['dealid'] ?? '',
      eventId: json['eventid'] ?? '',
    );
  }
}
