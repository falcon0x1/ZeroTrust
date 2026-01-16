import 'package:get/get.dart';
import '../../breach_check/controllers/breach_controller.dart';

/// Controller for Risk Score calculation
class RiskScoreController extends GetxController {
  final RxInt score = 100.obs;
  final RxBool hasScanned = false.obs;

  /// Calculate risk score based on breach results
  void calculateScore() {
    // Get breach controller if it exists
    if (!Get.isRegistered<BreachController>()) {
      return;
    }

    final breachController = Get.find<BreachController>();

    if (!breachController.hasSearched.value) {
      hasScanned.value = false;
      return;
    }

    hasScanned.value = true;
    int calculatedScore = 100;

    // Deduct 10 points per breach
    calculatedScore -= breachController.breachCount * 10;

    // Deduct 20 extra points if passwords were compromised
    if (breachController.hasPasswordCompromised) {
      calculatedScore -= 20;
    }

    // Ensure score doesn't go below 0
    score.value = calculatedScore.clamp(0, 100);
  }

  /// Get score status label
  String get statusLabel {
    if (score.value >= 70) return 'Safe';
    if (score.value >= 40) return 'Caution';
    return 'Critical';
  }

  /// Get status description
  String get statusDescription {
    if (score.value >= 70) {
      return 'Your account appears to be secure with minimal exposure.';
    }
    if (score.value >= 40) {
      return 'Some risks detected. Consider updating your passwords.';
    }
    return 'High risk! Immediate action required to secure your accounts.';
  }
}
