import 'package:get/get.dart';
import '../data/models/breach_model.dart';
import '../data/services/breach_service.dart';

/// Controller for managing breach check state and logic
class BreachController extends GetxController {
  final BreachService _breachService = BreachService();

  // Observable state
  final RxList<BreachModel> breaches = <BreachModel>[].obs;
  final RxBool isLoading = false.obs;
  final RxBool hasSearched = false.obs;
  final RxString error = ''.obs;
  final RxString lastSearchedEmail = ''.obs;

  /// Check email for breaches
  Future<void> checkEmail(String email) async {
    if (email.trim().isEmpty) {
      error.value = 'Please enter an email address';
      return;
    }

    try {
      isLoading.value = true;
      error.value = '';
      hasSearched.value = false;

      final results = await _breachService.checkEmail(email.trim());

      breaches.assignAll(results);
      lastSearchedEmail.value = email.trim();
      hasSearched.value = true;
    } catch (e) {
      error.value = e.toString().replaceAll('Exception:', '').trim();
      breaches.clear();
    } finally {
      isLoading.value = false;
    }
  }

  /// Get total number of breaches found
  int get breachCount => breaches.length;

  /// Check if any breach has password compromised
  bool get hasPasswordCompromised =>
      breaches.any((breach) => breach.hasPasswordCompromised);

  /// Get unique list of all compromised data types
  List<String> get allCompromisedDataClasses {
    final Set<String> dataClasses = {};
    for (final breach in breaches) {
      dataClasses.addAll(breach.dataClasses);
    }
    return dataClasses.toList()..sort();
  }

  /// Clear all results and reset state
  void clearResults() {
    breaches.clear();
    hasSearched.value = false;
    error.value = '';
    lastSearchedEmail.value = '';
  }
}
