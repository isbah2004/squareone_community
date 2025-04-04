import 'dart:developer';

import 'package:squareone_community/constants/app_exports.dart';
import 'package:squareone_community/models/redeem_data.dart';

class RedeemDataProvider extends ChangeNotifier {
  final List<RedeemData> _redeemData = [];
  final List<Deal> _redeemedDeals = [];
  final List _redeemedDealsId = [];
  List<RedeemData> get redeemData => _redeemData;
  List<Deal> get redeemedDeals => _redeemedDeals;
  bool _loading = false;
  bool get loading => _loading;
  set loading(bool value) {
    _loading = value;
    notifyListeners();
  }

  Future<void> fetchRedeemData({required context}) async {
    loading = true;
    final user = Provider.of<UserProvider>(context, listen: false).user!;
  await  _fetchDealId(context: context, userId: user.id);

    if (_redeemedDealsId.isNotEmpty) {

      loading = true;
      try {
        await _fetchDealId(context: context, userId: user.id);
        _redeemedDeals.clear();
        Provider.of<DealProvider>(context, listen: false).deals.forEach(
          (deal) {
            if (_redeemedDealsId.contains(deal.dealId)) {
              _redeemedDeals.add(deal);
            }
          },
          
        );
        log(_redeemedDeals.toString());
      } finally {
        loading = false;
      }
    }

    loading = false;
  }

  Future<void> _fetchDealId({required context, required String userId}) async {
    try {
      final response = await Api.post(
          context: context, url: Url.redeemData, body: {'userId': userId});
      if (response.statusCode == 200) {
        _redeemedDealsId.clear();
        final List<dynamic> responseData = json.decode(response.body);
        for (var deal in responseData) {
          _redeemedDealsId.add(deal['dealid']);
        }
        log('Redeemed Deals: $_redeemedDealsId');
        notifyListeners();
      }
    } catch (e) {
      Utils.showFailureFlushbar(
          context: context,
          message: 'An unexpected error occurred. Please try again.');
    }
  }
}
