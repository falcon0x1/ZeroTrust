import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/widgets/cyber_scaffold.dart';
import '../../../core/widgets/tech_frame.dart';
import '../../../core/widgets/glitch_text.dart';
import '../controllers/integrity_controller.dart';
import '../controllers/wifi_security_controller.dart';

class IntegrityScreen extends StatelessWidget {
  const IntegrityScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final integrityCtrl = Get.put(IntegrityController());
    final wifiCtrl = Get.put(WifiSecurityController());

    return CyberScaffold(
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 20),
            // Header
            const GlitchText(
              'SYSTEM INTEGRITY',
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                letterSpacing: 3,
                color: AppColors.neonCyan,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'DEVICE_STATUS: MONITORING',
              style: TextStyle(
                fontFamily: 'ShareTechMono',
                color: AppColors.neonCyan.withValues(alpha: 0.7),
                letterSpacing: 1,
              ),
            ),
            const SizedBox(height: 32),

            // 1. Root/Jailbreak Status
            Obx(
              () => _buildIntegrityCard(
                title: 'OS SECURITY',
                status: integrityCtrl.isJailbroken.value
                    ? 'COMPROMISED'
                    : 'SECURE',
                description: integrityCtrl.isJailbroken.value
                    ? 'Root access detected. System vulnerable.'
                    : 'No root access detected.',
                isError: integrityCtrl.isJailbroken.value,
                icon: Icons.system_security_update_good,
                isLoading: integrityCtrl.isLoading.value,
              ),
            ),

            // 2. Lock Screen Status
            Obx(
              () => _buildIntegrityCard(
                title: 'LOCK SCREEN',
                status: integrityCtrl.hasSecureLock.value
                    ? 'ACTIVE'
                    : 'DISABLED',
                description: integrityCtrl.hasSecureLock.value
                    ? 'Device features secure authentication.'
                    : 'No PIN/Pattern detected. Enable immediately.',
                isError: !integrityCtrl.hasSecureLock.value,
                icon: Icons.lock_outline,
                isLoading: integrityCtrl.isLoading.value,
              ),
            ),

            // 3. Developer Options
            Obx(
              () => _buildIntegrityCard(
                title: 'DEBUG MODE',
                status: integrityCtrl.isDevMode.value ? 'ENABLED' : 'DISABLED',
                description: integrityCtrl.isDevMode.value
                    ? 'USB Debugging enabled. Risk of Juice Jacking.'
                    : 'Developer options are secure.',
                isError: integrityCtrl.isDevMode.value, // Warning state
                isWarning: true,
                icon: Icons.developer_mode,
                isLoading: integrityCtrl.isLoading.value,
              ),
            ),

            // 4. WiFi Security
            Obx(
              () => _buildIntegrityCard(
                title: 'NETWORK LINK',
                status: wifiCtrl.wifiName.value.toUpperCase(),
                description: wifiCtrl.isRiskyNetwork.value
                    ? 'Unsecured public network detected.'
                    : 'Connection appears standard.',
                isError: wifiCtrl.isRiskyNetwork.value,
                icon: Icons.wifi,
                isLoading: wifiCtrl.isLoading.value,
                onRefresh: wifiCtrl.scanWifi,
              ),
            ),

            const SizedBox(height: 80),
          ],
        ),
      ),
    );
  }

  Widget _buildIntegrityCard({
    required String title,
    required String status,
    required String description,
    required bool isError,
    bool isWarning = false,
    required IconData icon,
    required bool isLoading,
    VoidCallback? onRefresh,
  }) {
    final color = isError
        ? AppColors.critical
        : (isWarning ? AppColors.caution : AppColors.safe);

    return TechFrame(
      borderColor: color,
      backgroundColor: color.withValues(alpha: 0.05),
      child: Row(
        children: [
          // Icon Box
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              border: Border.all(color: color.withValues(alpha: 0.5)),
              color: color.withValues(alpha: 0.1),
            ),
            child: isLoading
                ? SizedBox(
                    width: 24,
                    height: 24,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      color: color,
                    ),
                  )
                : Icon(icon, color: color, size: 24),
          ),
          const SizedBox(width: 16),

          // Content
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        color: AppColors.textMuted,
                        fontSize: 12,
                        letterSpacing: 1,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    if (onRefresh != null && !isLoading)
                      GestureDetector(
                        onTap: onRefresh,
                        child: const Icon(
                          Icons.refresh,
                          color: AppColors.textMuted,
                          size: 16,
                        ),
                      ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  status,
                  style: TextStyle(
                    color: color,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 1.5,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  description,
                  style: const TextStyle(
                    color: AppColors.textSecondary,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
