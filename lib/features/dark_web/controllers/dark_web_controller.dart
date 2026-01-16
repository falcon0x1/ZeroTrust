import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../breach_check/controllers/breach_controller.dart';

/// Controller for Dark Web Monitoring feature
class DarkWebController extends GetxController {
  final RxList<DarkWebAlert> alerts = <DarkWebAlert>[].obs;
  final RxBool isMonitoring = false.obs;
  final RxString monitoredEmail = ''.obs;
  final RxBool isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    _loadMonitoringStatus();
  }

  Future<void> _loadMonitoringStatus() async {
    final prefs = await SharedPreferences.getInstance();
    monitoredEmail.value = prefs.getString('monitored_email') ?? '';
    isMonitoring.value = monitoredEmail.value.isNotEmpty;

    // Load saved alerts
    final alertsJson = prefs.getStringList('dark_web_alerts') ?? [];
    // In a real app, we'd parse these properly
    if (alertsJson.isNotEmpty && alerts.isEmpty) {
      _generateSampleAlerts();
    }
  }

  Future<void> startMonitoring(String email) async {
    if (email.trim().isEmpty) return;

    isLoading.value = true;

    // Simulate API call
    await Future.delayed(const Duration(seconds: 2));

    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('monitored_email', email.trim());

    monitoredEmail.value = email.trim();
    isMonitoring.value = true;

    // Check for existing breaches from BreachController
    if (Get.isRegistered<BreachController>()) {
      final breachController = Get.find<BreachController>();
      if (breachController.breaches.isNotEmpty) {
        _generateAlertsFromBreaches(breachController);
      }
    }

    // Generate sample alerts for demo
    _generateSampleAlerts();

    isLoading.value = false;
  }

  void _generateAlertsFromBreaches(BreachController breachController) {
    for (final breach in breachController.breaches) {
      alerts.add(
        DarkWebAlert(
          id: 'breach_${breach.name.toLowerCase().replaceAll(' ', '_')}',
          title: '${breach.name} Breach Detected',
          description:
              'Your email was found in the ${breach.name} data breach.',
          severity: breach.hasPasswordCompromised
              ? AlertSeverity.critical
              : AlertSeverity.warning,
          timestamp: breach.breachDate,
          isRead: false,
        ),
      );
    }
  }

  void _generateSampleAlerts() {
    if (alerts.isEmpty) {
      alerts.addAll([
        DarkWebAlert(
          id: 'alert_1',
          title: 'New Breach Detected',
          description:
              'Your credentials may have been exposed in a recent data leak on a forum.',
          severity: AlertSeverity.critical,
          timestamp: DateTime.now().subtract(const Duration(hours: 2)),
          isRead: false,
        ),
        DarkWebAlert(
          id: 'alert_2',
          title: 'Dark Web Mention',
          description: 'Your email address was found in a password dump.',
          severity: AlertSeverity.warning,
          timestamp: DateTime.now().subtract(const Duration(days: 1)),
          isRead: true,
        ),
        DarkWebAlert(
          id: 'alert_3',
          title: 'Monitoring Active',
          description: 'Dark web monitoring has been enabled for your email.',
          severity: AlertSeverity.info,
          timestamp: DateTime.now().subtract(const Duration(days: 3)),
          isRead: true,
        ),
      ]);
    }
  }

  Future<void> stopMonitoring() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('monitored_email');
    await prefs.remove('dark_web_alerts');

    monitoredEmail.value = '';
    isMonitoring.value = false;
    alerts.clear();
  }

  void markAsRead(String alertId) {
    final index = alerts.indexWhere((a) => a.id == alertId);
    if (index != -1) {
      alerts[index] = alerts[index].copyWith(isRead: true);
    }
  }

  int get unreadCount => alerts.where((a) => !a.isRead).length;
}

enum AlertSeverity { info, warning, critical }

class DarkWebAlert {
  final String id;
  final String title;
  final String description;
  final AlertSeverity severity;
  final DateTime timestamp;
  final bool isRead;

  DarkWebAlert({
    required this.id,
    required this.title,
    required this.description,
    required this.severity,
    required this.timestamp,
    this.isRead = false,
  });

  DarkWebAlert copyWith({bool? isRead}) {
    return DarkWebAlert(
      id: id,
      title: title,
      description: description,
      severity: severity,
      timestamp: timestamp,
      isRead: isRead ?? this.isRead,
    );
  }
}
