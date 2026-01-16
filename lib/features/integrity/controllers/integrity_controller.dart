import 'package:get/get.dart';
import '../data/services/device_integrity_service.dart';

class IntegrityController extends GetxController {
  final DeviceIntegrityService _service = DeviceIntegrityService();

  final RxBool isJailbroken = false.obs;
  final RxBool isRealDevice = true.obs;
  final RxBool isDevMode = false.obs;
  final RxBool hasSecureLock = true.obs;
  final RxBool isLoading = true.obs;

  @override
  void onInit() {
    super.onInit();
    checkIntegrity();
  }

  Future<void> checkIntegrity() async {
    isLoading.value = true;
    final report = await _service.getFullIntegrityReport();

    isJailbroken.value = report['isJailbroken'];
    isRealDevice.value = report['isRealDevice'];
    isDevMode.value = report['isDevMode'];
    hasSecureLock.value = report['hasSecureLock'];

    isLoading.value = false;
  }

  // Overall status
  bool get isCompromised => isJailbroken.value || !hasSecureLock.value;
  int get riskScoreDeduction {
    int deduction = 0;
    if (isJailbroken.value) deduction += 50;
    if (!hasSecureLock.value) deduction += 20;
    if (isDevMode.value) deduction += 10;
    return deduction;
  }
}
