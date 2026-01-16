import 'package:get/get.dart';
import '../data/services/wifi_security_service.dart';

class WifiSecurityController extends GetxController {
  final WifiSecurityService _service = WifiSecurityService();

  final RxString wifiName = 'Unknown'.obs;
  final RxBool isRiskyNetwork = false.obs;
  final RxBool isLoading = true.obs;

  @override
  void onInit() {
    super.onInit();
    scanWifi();
  }

  Future<void> scanWifi() async {
    isLoading.value = true;

    // Simulate delay for "scanning" effect
    await Future.delayed(const Duration(seconds: 1));

    final ssid = await _service.getWifiName();
    wifiName.value = ssid?.replaceAll('"', '') ?? 'Not Connected';

    isRiskyNetwork.value = _service.isRiskySSID(ssid);

    isLoading.value = false;
  }
}
