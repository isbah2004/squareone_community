

class Ads {
  final String id;
  final String banner;
  final String createdBy;
  final String brandId;
  final String dealId;
  final DateTime startAt;
  final DateTime endAt;

  Ads({
    required this.id,
    required this.banner,
    required this.createdBy,
    required this.brandId,
    required this.dealId,
    required this.startAt,
    required this.endAt,
  });

  factory Ads.fromJson(Map<String, dynamic> json) {
    return Ads(
      id: json['id'] as String,
      banner: json['banner'] as String,
      createdBy: json['createdby'] as String,
      brandId: json['brandid'] as String,
      dealId: json['dealid'] as String,
      startAt: DateTime.parse(json['startat'] as String),
      endAt: DateTime.parse(json['endat'] as String),
    );
  }

 
}