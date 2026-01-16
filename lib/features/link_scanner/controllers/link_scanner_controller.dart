import 'package:get/get.dart';
import '../data/models/link_scan_result.dart';
import '../data/services/link_scanner_service.dart';

/// Controller for Link Scanner feature
class LinkScannerController extends GetxController {
  final LinkScannerService _service = LinkScannerService();

  final Rx<LinkScanResult?> lastResult = Rx<LinkScanResult?>(null);
  final RxList<LinkScanResult> scanHistory = <LinkScanResult>[].obs;
  final RxBool isLoading = false.obs;
  final RxString error = ''.obs;

  /// Scan a URL for threats
  Future<void> scanUrl(String url) async {
    if (url.trim().isEmpty) {
      error.value = 'Please enter a URL to scan';
      return;
    }

    try {
      isLoading.value = true;
      error.value = '';

      final result = await _service.scanUrl(url.trim());
      lastResult.value = result;

      // Add to history (avoid duplicates)
      if (!scanHistory.any((r) => r.url == result.url)) {
        scanHistory.insert(0, result);
        // Keep only last 10 scans
        if (scanHistory.length > 10) {
          scanHistory.removeLast();
        }
      }
    } catch (e) {
      error.value = e.toString().replaceAll('Exception:', '').trim();
      lastResult.value = null;
    } finally {
      isLoading.value = false;
    }
  }

  /// Clear the last scan result
  void clearResult() {
    lastResult.value = null;
    error.value = '';
  }

  /// Clear all scan history
  void clearHistory() {
    scanHistory.clear();
    lastResult.value = null;
  }
}
