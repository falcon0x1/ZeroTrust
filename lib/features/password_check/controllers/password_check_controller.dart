import 'package:get/get.dart';
import '../data/services/password_check_service.dart';

class PasswordCheckController extends GetxController {
  final PasswordCheckService _service = PasswordCheckService();

  final RxBool isLoading = false.obs;
  final RxInt exposureCount = (-1).obs; // -1 = initial, 0 = safe, >0 = leaked
  final RxString lastCheckedPassword = ''.obs;

  Future<void> checkPassword(String password) async {
    if (password.isEmpty) return;

    isLoading.value = true;
    lastCheckedPassword.value = password; // Should obscure in UI

    final count = await _service.checkPassword(password);
    exposureCount.value = count;

    isLoading.value = false;
  }

  void reset() {
    exposureCount.value = -1;
    lastCheckedPassword.value = '';
  }
}
