import 'dart:convert';

class WorkingHour {
  final String day;
  final String end;
  final String start;
  final bool closes;

  WorkingHour({
    required this.day,
    required this.end,
    required this.start,
    required this.closes,
  });

  factory WorkingHour.fromJson(Map<String, dynamic> json) {
    return WorkingHour(
      day: json['day'],
      end: _convertToAmPm(json['end']),
      start: _convertToAmPm(json['start']),
      closes: json['closes'],
    );
  }



  static String _convertToAmPm(String time) {
    if (time.isNotEmpty) {
      final parts = time.split(':');
      final hour = int.parse(parts[0]);
      final minute = parts[1];
      final period = hour >= 12 ? 'PM' : 'AM';
      final formattedHour = hour % 12 == 0 ? 12 : hour % 12;
      return '$formattedHour:$minute $period';
    }
    return '';
  }
}

class Deal {final String code;
  final String dealId;
  final String dealTitle;
  final String dealDescription;
  final String dealTagline;
  final DateTime startDate;
  final DateTime endDate;
  final DateTime createdAt;
  final String picture;
  final String banner;
  final String category;
  final String type;
  final String brandId;
  Deal( {required this.brandId,
    required this.category,
    required this.dealId,
    required this.code,
    required this.type,
    required this.dealTitle,
    required this.dealDescription,
    required this.dealTagline,
    required this.startDate,
    required this.endDate,
    required this.createdAt,
    required this.picture,
    required this.banner,
  });

  factory Deal.fromJson(Map<String, dynamic> json,String brandId ,String category) {
    return Deal(
      code: json['code'] ?? '',
      type: json['type'] ?? '',
      category: category,
      dealId: json['dealid'] ?? '',
      dealTitle: json['dealtitle'] ?? '',
      dealDescription: json['dealdescription'] ?? '',
      dealTagline: json['dealtagline'] ?? '',
      startDate: json['startdate'] != null
          ? DateTime.parse(json['startdate'])
          : DateTime.now(),
      endDate: json['enddate'] != null
          ? DateTime.parse(json['enddate'])
          : DateTime.now(),
      createdAt: json['createdat'] != null
          ? DateTime.parse(json['createdat'])
          : DateTime.now(),
      picture: json['picture'] ?? '',
      banner: json['banner'] ?? '', brandId: brandId,
    );
  }
}

class Brand {
  final String brandId;
  final String brandName;
  final String category;
  final String logoImage;
  final String createdBy;
  final DateTime createdAt;
  final String brandWhatsappNo;
  final String description;
  final List<WorkingHour> workingHours;
  final List<Deal> deals;

  Brand({
    required this.brandId,
    required this.brandName,
    required this.category,
    required this.logoImage,
    required this.createdBy,
    required this.createdAt,
    required this.brandWhatsappNo,
    required this.description,
    required this.workingHours,
    required this.deals,
  });

  factory Brand.fromJson(Map<String, dynamic> json, String brandId,String category) {

    var workingHoursFromJson = jsonDecode(json['workinghours']) as List;
    List<WorkingHour> workingHourList =
        workingHoursFromJson.map((i) => WorkingHour.fromJson(i)).toList();
    var dealsFromJson = json['deals'] as List;
    List<Deal> dealList = dealsFromJson.map((i) => Deal.fromJson(i, brandId, category)).where((deal) => deal.dealId.isNotEmpty).toList();

    return Brand(
      brandId: json['brandid'],
      brandName: json['brandname'],
      category: json['category'],
      logoImage: json['logoimage'],
      createdBy: json['createdby'],
      createdAt: DateTime.parse(json['createdat']),
      brandWhatsappNo: json['brandwhatsappno'],
      description: json['description'],
      workingHours: workingHourList,
      deals: dealList,
    );
  }

  Brand copyWith({
    String? brandId,
    String? brandName,
    String? category,
    String? logoImage,
    String? createdBy,
    DateTime? createdAt,
    String? brandWhatsappNo,
    String? description,
    List<WorkingHour>? workingHours,
    List<Deal>? deals,
  }) {
    return Brand(
      brandId: brandId ?? this.brandId,
      brandName: brandName ?? this.brandName,
      category: category ?? this.category,
      logoImage: logoImage ?? this.logoImage,
      createdBy: createdBy ?? this.createdBy,
      createdAt: createdAt ?? this.createdAt,
      brandWhatsappNo: brandWhatsappNo ?? this.brandWhatsappNo,
      description: description ?? this.description,
      workingHours: workingHours ?? this.workingHours,
      deals: deals ?? this.deals,
    );
  }
}
