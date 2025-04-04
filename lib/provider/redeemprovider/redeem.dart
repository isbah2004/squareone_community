import 'dart:developer';

import 'package:squareone_community/components/bottomsheet/deal_success_bottomsheet.dart';
import 'package:squareone_community/constants/app_exports.dart';

class RedeemProvider extends ChangeNotifier {
  bool _loading = false;
  bool get loading => _loading;
  set loading(bool value) {
    _loading = value;
    notifyListeners();
  }

  String code = '';
  Future<void> redeemCode(
      {required String dealId,
      required String brandId,
      required context}) async {
    final user = Provider.of<UserProvider>(context, listen: false).user!;
    loading = true;

    try {
      final response = await Api.post(
        context: context,
        url: Url.redeem,
        body: {
          'dealId': dealId,
          'brandId': brandId,
          'userId': user.id,
        },
      );
      log(response.statusCode.toString());
      if (response.statusCode == 201) {
        Navigator.of(context).pop();
        showModalBottomSheet(
          context: context,
          builder: (context) {
            return DealSuccessBottomSheet();
          },
        );
      } else if (response.statusCode == 400) {
        Utils.showFailureFlushbar(
            context: context, message: 'You have already redeemed this deal');
      } else {
        Utils.showFailureFlushbar(
            context: context, message: 'An unknown error occurred');
      }
    } catch (e) {
      Utils.showFailureFlushbar(
          context: context, message: 'An unknown error occurred');
    } finally {
      loading = false;
    }
  }
}
