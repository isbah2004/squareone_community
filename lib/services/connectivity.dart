import 'package:squareone_community/constants/app_exports.dart';
import 'package:get/get.dart';
class InternetController extends GetxController {
  final BuildContext context;
  InternetController({required this.context}){
connectivity.onConnectivityChanged.listen(netStatus);
  }
  Connectivity connectivity = Connectivity();


  netStatus(List<ConnectivityResult> connectivityResults) {
    if (connectivityResults.contains(ConnectivityResult.none)) {
      Get.rawSnackbar(
          titleText: SizedBox(
            width: double.maxFinite,
            height: Get.height * 0.954,
            child:  Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Center(
                  child: Icon(
                    Icons.wifi_off_rounded,
                    size: 120,
                    color: Theme.of(context).colorScheme.onSurface, 
                  ),
                )
              ],
            ),
          ),
          messageText: const SizedBox(),
          backgroundColor: Theme.of(context).colorScheme.surface,
          isDismissible: false,
          duration: const Duration(days: 9999));
    } else {
      if (Get.isSnackbarOpen) {
        Get.closeCurrentSnackbar();
      }
    }
  }
}