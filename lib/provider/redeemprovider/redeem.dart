import 'package:squareone_community/components/bottomsheet/deal_success_bottomsheet.dart';
import 'package:squareone_community/constants/app_exports.dart';
import 'dart:math';

class RedeemProvider extends ChangeNotifier {
  bool _loading = false;
  bool get loading => _loading;
  set loading(bool value) {
    _loading = value;
    notifyListeners();
  }

  String generateRandomCode() {
    int length = 9;
    String chars =
        'ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789';
    Random rand = Random();
    String code = String.fromCharCodes(
      Iterable.generate(
        length,
        (_) => chars.codeUnitAt(
          rand.nextInt(chars.length),
        ),
      ),
    );
    return code.replaceAllMapped(RegExp(r".{3}"), (match) => "${match.group(0)}-").substring(0, length + 2);
  }

  String code = '';
  Future<void> sendCode(
      {required String dealId,
      required String brandId,
      required context}) async {
        final user = Provider.of<UserProvider>(context, listen: false).user!;
        loading = true;
    code = generateRandomCode();
    try {
      final response = await Api.post(context: context,
        url: Url.code,
        body: {
          'dealId': dealId,
          'brandId': brandId,
          'userId': user.id,
          'code': code,
        },
      );
      // dev.log(response.body);
      if (response.statusCode == 201) {
       
        showModalBottomSheet(
          context: context,
          builder: (context) {
            return DealSuccessBottomSheet(
              code: code,
            );
          },
        );
      }
     else if(response.statusCode == 400){
      Utils.showFailureFlushbar(context: context, message: 'You have already redeemed this deal');
     }
     else{
        Utils.showFailureFlushbar(context: context, message: 'An unknown error occurred');
     }
    } catch (e) {
       Utils.showFailureFlushbar(context: context, message: 'An unknown error occurred');
    }
    finally {
      loading = false;
    }
  }
}
