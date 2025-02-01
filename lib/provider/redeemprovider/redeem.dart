import 'package:squareone_community/components/bottomsheet/redeem_sheet.dart';
import 'package:squareone_community/constants/app_exports.dart';
import 'dart:math';
import 'dart:developer' as dev;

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
        loading = true;
    code = generateRandomCode();
    try {
      final response = await Api.post(context: context,
        url: Url.code,
        body: {
          'dealId': dealId,
          'brandId': brandId,
          'userId': DataStore.userProfile().id,
          'code': code,
        },
      );
      dev.log(response.body);
      if (response.statusCode == 201) {
        dev.log('Code sent successfully');
        showModalBottomSheet(
          context: context,
          builder: (context) {
            return DealBottomSheet(
              code: code,
            );
          },
        );
      }
    } catch (e) {
      dev.log(e.toString());
    }
    finally {
      loading = false;
    }
  }
}
