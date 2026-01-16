import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/widgets/cyber_scaffold.dart';
import '../../../core/widgets/tech_frame.dart';
import '../../../core/widgets/glitch_text.dart';
import '../controllers/password_check_controller.dart';

class PasswordCheckScreen extends StatelessWidget {
  const PasswordCheckScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(PasswordCheckController());
    final passController = TextEditingController();

    return CyberScaffold(
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 20),
            // Header
            const GlitchText(
              'PASSWORD VAULT',
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                letterSpacing: 3,
                color: AppColors.neonCyan,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'K-ANONYMITY CHECK PROTOCOL',
              style: TextStyle(
                fontFamily: 'ShareTechMono',
                color: AppColors.neonCyan.withValues(alpha: 0.7),
                letterSpacing: 1,
              ),
            ),
            const SizedBox(height: 32),

            // Info Card
            const TechFrame(
              borderColor: AppColors.electricBlue,
              child: Text(
                'SECURE PROTOCOL: Your password is NOT sent to any server. We use k-Anonymity hashing (SHA-1 prefix) to check exposure without revealing your data.',
                style: TextStyle(height: 1.5, color: AppColors.textSecondary),
              ),
            ),

            // Input Area
            TechFrame(
              borderColor: AppColors.neonCyan,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'INPUT CREDENTIALS',
                    style: TextStyle(
                      color: AppColors.neonCyan,
                      letterSpacing: 2,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 16),
                  TextField(
                    controller: passController,
                    obscureText: true,
                    style: const TextStyle(
                      fontFamily: 'monospace',
                      letterSpacing: 2,
                    ),
                    decoration: const InputDecoration(
                      hintText: '••••••••',
                      prefixIcon: Icon(Icons.key, color: AppColors.neonCyan),
                    ),
                  ),
                  const SizedBox(height: 24),
                  SizedBox(
                    width: double.infinity,
                    child: Obx(
                      () => ElevatedButton.icon(
                        onPressed: controller.isLoading.value
                            ? null
                            : () =>
                                  controller.checkPassword(passController.text),
                        icon: controller.isLoading.value
                            ? const SizedBox(
                                width: 20,
                                height: 20,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                  color: AppColors.background,
                                ),
                              )
                            : const Icon(Icons.saved_search),
                        label: Text(
                          controller.isLoading.value
                              ? 'HASHING...'
                              : 'AUDIT PASSWORD',
                          style: const TextStyle(letterSpacing: 2),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // Results
            Obx(() {
              if (controller.exposureCount.value == -1) {
                return const SizedBox.shrink();
              }
              return _buildResultCard(controller.exposureCount.value);
            }),
          ],
        ),
      ),
    );
  }

  Widget _buildResultCard(int count) {
    // 0 means Safe
    // >0 means Leaked
    final isSafe = count == 0;
    final color = isSafe ? AppColors.safe : AppColors.critical;

    return TechFrame(
      borderColor: color,
      backgroundColor: color.withValues(alpha: 0.1),
      child: Column(
        children: [
          Icon(
            isSafe ? Icons.verified_user : Icons.warning_amber_rounded,
            size: 64,
            color: color,
          ),
          const SizedBox(height: 16),
          GlitchText(
            isSafe ? 'NO BREACH DETECTED' : 'PASSWORD COMPROMISED',
            style: TextStyle(
              color: color,
              fontSize: 24,
              fontWeight: FontWeight.bold,
              letterSpacing: 2,
            ),
          ),
          const SizedBox(height: 12),
          if (!isSafe) ...[
            Text(
              'This password has appeared in',
              style: const TextStyle(color: AppColors.textPrimary),
            ),
            Text(
              '$count DATA BREACHES',
              style: TextStyle(
                color: color,
                fontSize: 32,
                fontWeight: FontWeight.bold,
                fontFamily: 'monospace',
              ),
            ),
            const SizedBox(height: 12),
            const Text(
              'Do not use this password on any account.',
              style: TextStyle(color: AppColors.critical),
            ),
          ] else
            const Text(
              'This password has not been found in any known public data breaches.',
              textAlign: TextAlign.center,
              style: TextStyle(color: AppColors.textSecondary),
            ),
        ],
      ),
    );
  }
}
