

class Event {
  final String id;
  final String title;
  final String description;
  final String background;
  final String banner;
  final DateTime startDate;
  final DateTime endDate;
  final List<String> activities;
  final bool liked;
  final bool going;

  Event({
    required this.id,
    required this.title,
    required this.description,
    required this.background,
    required this.banner,
    required this.startDate,
    required this.endDate,
    required this.activities,
    required this.liked,
    required this.going,
  });

  factory Event.fromJson(Map<String, dynamic> json) {
    String startDate = json['start_date'].split('T')[0];
    String endDate = json['end_date'].split('T')[0];

   
    return Event(
      id: json['id'],
      title: json['title'],
      description: json['description'],
      background: json['background'],
      banner: json['banner'],
      startDate: DateTime.parse(startDate),
      endDate: DateTime.parse(endDate),
      activities: List<String>.from(json['activities']),
      liked: json['liked'],
      going: json['going'],
    );
  }

  
}