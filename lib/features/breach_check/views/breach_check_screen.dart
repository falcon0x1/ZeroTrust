import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/widgets/cyber_scaffold.dart';
import '../../../core/widgets/tech_frame.dart';
import '../../../core/widgets/glitch_text.dart';
import '../controllers/breach_controller.dart';
import '../data/models/breach_model.dart';
import 'package:intl/intl.dart';

class BreachCheckScreen extends StatelessWidget {
  const BreachCheckScreen({super.key});

  Future<void> _openOfficialCheck() async {
    final Uri url = Uri.parse('https://haveibeenpwned.com/');
    if (!await launchUrl(url, mode: LaunchMode.externalApplication)) {
      Get.snackbar('Error', 'Could not open browser');
    }
  }

  @override
  Widget build(BuildContext context) {
    final BreachController controller = Get.put(BreachController());
    final TextEditingController emailController = TextEditingController();

    return CyberScaffold(
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 10),
            // Header
            Row(
              children: [
                const Icon(
                  Icons.email_outlined,
                  color: AppColors.neonCyan,
                  size: 28,
                ),
                const SizedBox(width: 12),
                const GlitchText(
                  'BREACH_SCANNER',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 2,
                    color: AppColors.neonCyan,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 32),

            // Input Section
            TechFrame(
              borderColor: AppColors.electricBlue,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'TARGET EMAIL ADDRESS',
                    style: TextStyle(
                      color: AppColors.electricBlue,
                      fontSize: 10,
                      letterSpacing: 1.5,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: emailController,
                    keyboardType: TextInputType.emailAddress,
                    style: const TextStyle(
                      fontFamily: 'monospace',
                      letterSpacing: 1,
                    ),
                    decoration: const InputDecoration(
                      hintText: 'user@example.com',
                      prefixIcon: Icon(
                        Icons.search,
                        color: AppColors.electricBlue,
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  SizedBox(
                    width: double.infinity,
                    child: Obx(
                      () => ElevatedButton.icon(
                        onPressed: controller.isLoading.value
                            ? null
                            : () => controller.checkEmail(emailController.text),
                        icon: controller.isLoading.value
                            ? const SizedBox(
                                width: 20,
                                height: 20,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                  color: AppColors.background,
                                ),
                              )
                            : const Icon(Icons.radar),
                        label: Text(
                          controller.isLoading.value
                              ? 'SCANNING DATABASE...'
                              : 'INITIATE SCAN',
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 16),

            // "Loose Ends" Fix: Deep Web Verification
            Center(
              child: TextButton.icon(
                onPressed: _openOfficialCheck,
                icon: const Icon(
                  Icons.open_in_new,
                  size: 16,
                  color: AppColors.textMuted,
                ),
                label: const Text(
                  'VERIFY ON OFFICIAL HIBP DATABASE',
                  style: TextStyle(
                    fontSize: 10,
                    color: AppColors.textMuted,
                    decoration: TextDecoration.underline,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 24),

            // Error Message
            Obx(() {
              if (controller.error.value.isNotEmpty) {
                return TechFrame(
                  borderColor: AppColors.critical,
                  backgroundColor: AppColors.critical.withValues(alpha: 0.1),
                  child: Row(
                    children: [
                      const Icon(
                        Icons.error_outline,
                        color: AppColors.critical,
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          controller.error.value,
                          style: const TextStyle(color: AppColors.critical),
                        ),
                      ),
                    ],
                  ),
                );
              }
              return const SizedBox.shrink();
            }),

            // Results List
            Obx(() {
              if (controller.breaches.isEmpty &&
                  !controller.isLoading.value &&
                  controller.error.value.isEmpty) {
                return const Center(
                  child: Padding(
                    padding: EdgeInsets.only(top: 40),
                    child: Text(
                      'NO ACTIVE THREATS DETECTED\nSYSTEM STANDBY',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: AppColors.textMuted,
                        letterSpacing: 2,
                        fontFamily: 'ShareTechMono',
                      ),
                    ),
                  ),
                );
              }

              return Column(
                children: controller.breaches
                    .map((breach) => _BreachCard(breach: breach))
                    .toList(),
              );
            }),

            const SizedBox(height: 80),
          ],
        ),
      ),
    );
  }
}

class _BreachCard extends StatelessWidget {
  final BreachModel breach;

  const _BreachCard({required this.breach});

  @override
  Widget build(BuildContext context) {
    final dateStr = DateFormat('yyyy-MM-dd').format(breach.breachDate);

    return TechFrame(
      borderColor: AppColors.critical,
      backgroundColor: AppColors.critical.withValues(alpha: 0.05),
      margin: const EdgeInsets.only(bottom: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  breach.name.toUpperCase(),
                  style: const TextStyle(
                    color: AppColors.critical,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 1,
                  ),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: AppColors.critical,
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Text(
                  'CRITICAL',
                  style: const TextStyle(
                    color: AppColors.background,
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            'DOMAIN: ${breach.domain}',
            style: const TextStyle(
              color: AppColors.textSecondary,
              fontFamily: 'monospace',
              fontSize: 12,
            ),
          ),
          Text(
            'DATE: $dateStr',
            style: const TextStyle(
              color: AppColors.textSecondary,
              fontFamily: 'monospace',
              fontSize: 12,
            ),
          ),
          const SizedBox(height: 12),
          const Divider(color: AppColors.critical),
          const SizedBox(height: 8),
          const Text(
            'COMPROMISED DATA:',
            style: TextStyle(
              color: AppColors.textPrimary,
              fontSize: 10,
              letterSpacing: 1,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 4),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: breach.dataClasses
                .map(
                  (item) => Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      border: Border.all(
                        color: AppColors.critical.withValues(alpha: 0.5),
                      ),
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: Text(
                      item,
                      style: const TextStyle(
                        color: AppColors.textPrimary,
                        fontSize: 10,
                      ),
                    ),
                  ),
                )
                .toList(),
          ),
          const SizedBox(height: 12),
          Text(
            breach.description.replaceAll(
              RegExp(r'<[^>]*>'),
              '',
            ), // Remove HTML
            style: const TextStyle(
              color: AppColors.textSecondary,
              fontSize: 12,
              height: 1.4,
            ),
          ),
        ],
      ),
    );
  }
}
