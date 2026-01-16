import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/widgets/cyber_scaffold.dart';
import '../../../core/widgets/tech_frame.dart';
import '../../../core/widgets/cyber_hud_painter.dart';
import '../../../core/widgets/glitch_text.dart';
import '../../../core/widgets/branding_footer.dart';
import '../controllers/risk_score_controller.dart';
import '../../integrity/views/integrity_screen.dart';
import '../../password_check/views/password_check_screen.dart';

class RiskScoreScreen extends StatelessWidget {
  const RiskScoreScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(RiskScoreController());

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
                const Icon(Icons.shield, color: AppColors.neonCyan, size: 28),
                const SizedBox(width: 12),
                const GlitchText(
                  'RISK_CALCULATOR',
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

            // Score HUD
            Center(
              child: Obx(() {
                controller.calculateScore();
                final score = controller.score.value;
                final hasScanned = controller.hasScanned.value;

                Color scoreColor;
                if (score >= 70) {
                  scoreColor = AppColors.safe;
                } else if (score >= 40) {
                  scoreColor = AppColors.caution;
                } else {
                  scoreColor = AppColors.critical;
                }

                return CyberHud(
                  size: 260,
                  primaryColor: hasScanned ? scoreColor : AppColors.neonCyan,
                  secondaryColor: AppColors.electricBlue,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        hasScanned ? '$score' : '--',
                        style: TextStyle(
                          fontSize: 64,
                          fontFamily: 'ShareTechMono',
                          fontWeight: FontWeight.bold,
                          color: hasScanned ? scoreColor : AppColors.textMuted,
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 2,
                        ),
                        decoration: BoxDecoration(
                          color: (hasScanned ? scoreColor : AppColors.textMuted)
                              .withValues(alpha: 0.2),
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: Text(
                          hasScanned ? 'SECURITY_LEVEL' : 'AWAITING_DATA',
                          style: TextStyle(
                            fontSize: 10,
                            letterSpacing: 1,
                            color: hasScanned
                                ? scoreColor
                                : AppColors.textMuted,
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              }),
            ),
            const SizedBox(height: 40),

            // Tools Section
            const Text(
              'SECURITY_MODULES',
              style: TextStyle(
                color: AppColors.textSecondary,
                letterSpacing: 2,
                fontSize: 12,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),

            _buildModuleButton(
              context,
              title: 'DEVICE INTEGRITY',
              subtitle: 'Root, WiFi, & OS Check',
              icon: Icons.phonelink_setup,
              color: AppColors.electricBlue,
              onTap: () => Get.to(() => const IntegrityScreen()),
            ),
            _buildModuleButton(
              context,
              title: 'PASSWORD AUDIT',
              subtitle: 'HIBP K-Anonymity Check',
              icon: Icons.password,
              color: AppColors.neonCyan,
              onTap: () => Get.to(() => const PasswordCheckScreen()),
            ),

            const SizedBox(height: 32),

            // Scoring Breakdown (Simplified)
            TechFrame(
              borderColor: AppColors.border,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Row(
                    children: [
                      Icon(
                        Icons.analytics_outlined,
                        color: AppColors.textMuted,
                        size: 16,
                      ),
                      SizedBox(width: 8),
                      Text(
                        'SCORING_LOGIC',
                        style: TextStyle(
                          color: AppColors.textMuted,
                          fontSize: 12,
                          letterSpacing: 1,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  _buildScoreRow('Base Security', '+100', AppColors.safe),
                  _buildScoreRow('Data Breach', '-10', AppColors.caution),
                  _buildScoreRow(
                    'Compromised Password',
                    '-20',
                    AppColors.critical,
                  ),
                  _buildScoreRow('Rooted Device', '-50', AppColors.critical),
                ],
              ),
            ),

            const SizedBox(height: 32),
            const BrandingFooter(),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Widget _buildModuleButton(
    BuildContext context, {
    required String title,
    required String subtitle,
    required IconData icon,
    required Color color,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: TechFrame(
        borderColor: color,
        backgroundColor: color.withValues(alpha: 0.05),
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Icon(icon, color: color, size: 32),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      color: color,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1,
                      fontSize: 14,
                    ),
                  ),
                  Text(
                    subtitle,
                    style: const TextStyle(
                      color: AppColors.textSecondary,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
            Icon(
              Icons.arrow_forward_ios,
              color: color.withValues(alpha: 0.5),
              size: 14,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildScoreRow(String label, String points, Color color) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: const TextStyle(color: AppColors.textPrimary, fontSize: 13),
          ),
          Text(
            points,
            style: TextStyle(
              color: color,
              fontFamily: 'monospace',
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}
