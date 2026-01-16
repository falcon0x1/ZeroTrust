import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'core/theme/app_theme.dart';
import 'core/constants/app_colors.dart';
import 'features/breach_check/views/breach_check_screen.dart';
import 'features/link_scanner/views/link_scanner_screen.dart';
import 'features/risk_score/views/risk_score_screen.dart';
import 'features/security_coach/views/security_coach_screen.dart';
import 'features/dark_web/views/dark_web_screen.dart';

void main() {
  runApp(const ZeroTrustApp());
}

class ZeroTrustApp extends StatelessWidget {
  const ZeroTrustApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'ZeroTrust',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.darkTheme,
      home: const MainNavigationScreen(),
    );
  }
}

class MainNavigationScreen extends StatelessWidget {
  const MainNavigationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final RxInt currentIndex = 0.obs;
    Get.put(currentIndex);

    final List<Widget> screens = [
      const BreachCheckScreen(),
      const LinkScannerScreen(),
      const DarkWebScreen(),
      const RiskScoreScreen(),
      const SecurityCoachScreen(),
    ];

    return Scaffold(
      body: Obx(
        () => IndexedStack(index: currentIndex.value, children: screens),
      ),
      bottomNavigationBar: Obx(
        () => Container(
          decoration: BoxDecoration(
            color: AppColors.surface,
            border: Border(
              top: BorderSide(
                color: AppColors.neonCyan.withValues(alpha: 0.2),
                width: 1,
              ),
            ),
            boxShadow: [
              BoxShadow(
                color: AppColors.neonCyan.withValues(alpha: 0.1),
                blurRadius: 20,
                offset: const Offset(0, -5),
              ),
            ],
          ),
          child: SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _buildNavItem(
                    context,
                    index: 0,
                    currentIndex: currentIndex,
                    icon: Icons.security,
                    label: 'BREACH',
                  ),
                  _buildNavItem(
                    context,
                    index: 1,
                    currentIndex: currentIndex,
                    icon: Icons.link,
                    label: 'LINKS',
                  ),
                  _buildNavItem(
                    context,
                    index: 2,
                    currentIndex: currentIndex,
                    icon: Icons.visibility,
                    label: 'DARKWEB',
                  ),
                  _buildNavItem(
                    context,
                    index: 3,
                    currentIndex: currentIndex,
                    icon: Icons.speed,
                    label: 'RISK',
                  ),
                  _buildNavItem(
                    context,
                    index: 4,
                    currentIndex: currentIndex,
                    icon: Icons.school,
                    label: 'COACH',
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildNavItem(
    BuildContext context, {
    required int index,
    required RxInt currentIndex,
    required IconData icon,
    required String label,
  }) {
    final isSelected = currentIndex.value == index;
    final color = isSelected ? AppColors.neonCyan : AppColors.textMuted;

    return GestureDetector(
      onTap: () => currentIndex.value = index,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
        decoration: BoxDecoration(
          color: isSelected
              ? AppColors.neonCyan.withValues(alpha: 0.15)
              : Colors.transparent,
          borderRadius: BorderRadius.circular(10),
          border: isSelected
              ? Border.all(color: AppColors.neonCyan.withValues(alpha: 0.3))
              : null,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              color: color,
              size: 20,
              shadows: isSelected
                  ? [
                      Shadow(
                        color: AppColors.neonCyan.withValues(alpha: 0.5),
                        blurRadius: 8,
                      ),
                    ]
                  : null,
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: TextStyle(
                color: color,
                fontSize: 9,
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
                letterSpacing: 0.5,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
