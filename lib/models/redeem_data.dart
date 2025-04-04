class RedeemData {
  final String id;
  final String userId;
  final String brandId;
  final String dealId;

  RedeemData({
    required this.id,
    required this.userId,
    required this.brandId,
    required this.dealId,
  });

  factory RedeemData.fromJson(Map<String, dynamic> json) {
    return RedeemData(
      id: json['id'],
      userId: json['userid'],
      brandId: json['brandid'],
      dealId: json['dealid'],
    );
  }
}
