import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../data/models/security_tip_model.dart';

/// Controller for Security Coach feature
class SecurityCoachController extends GetxController {
  final RxList<SecurityTipModel> tips = <SecurityTipModel>[].obs;
  final RxBool isLoading = true.obs;

  @override
  void onInit() {
    super.onInit();
    loadTips();
  }

  /// Load tips and restore completion status from storage
  Future<void> loadTips() async {
    isLoading.value = true;

    try {
      final prefs = await SharedPreferences.getInstance();
      final allTips = SecurityTips.getAll();

      // Restore completion status
      for (var tip in allTips) {
        final isCompleted = prefs.getBool('tip_${tip.id}') ?? false;
        tip.isCompleted = isCompleted;
      }

      tips.assignAll(allTips);
    } finally {
      isLoading.value = false;
    }
  }

  /// Toggle completion status and save to storage
  Future<void> toggleCompletion(String tipId) async {
    final index = tips.indexWhere((t) => t.id == tipId);
    if (index == -1) return;

    final tip = tips[index];
    tip.isCompleted = !tip.isCompleted;
    tips[index] = tip.copyWith(isCompleted: tip.isCompleted);

    // Save to storage
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('tip_$tipId', tip.isCompleted);

    tips.refresh();
  }

  /// Get completion percentage
  int get completedCount => tips.where((t) => t.isCompleted).length;
  int get totalCount => tips.length;
  double get completionPercentage =>
      totalCount > 0 ? (completedCount / totalCount) * 100 : 0;
}
