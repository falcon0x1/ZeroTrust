import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../../core/constants/app_colors.dart';

class BrandingFooter extends StatelessWidget {
  const BrandingFooter({super.key});

  Future<void> _launchUrl() async {
    final Uri url = Uri.parse('https://github.com/falcon0x1');
    if (!await launchUrl(url, mode: LaunchMode.externalApplication)) {
      debugPrint('Could not launch $url');
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: _launchUrl,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 10),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.code, color: AppColors.textMuted, size: 14),
                const SizedBox(width: 8),
                Text(
                  'ENGINEERED BY',
                  style: TextStyle(
                    fontFamily: 'ShareTechMono',
                    color: AppColors.textMuted.withValues(alpha: 0.7),
                    fontSize: 10,
                    letterSpacing: 2,
                  ),
                ),
                const SizedBox(width: 8),
                const Icon(Icons.code, color: AppColors.textMuted, size: 14),
              ],
            ),
            const SizedBox(height: 8),
            const Text(
              'FALCON0X1',
              style: TextStyle(
                fontFamily: 'ShareTechMono',
                color: AppColors.neonCyan,
                fontSize: 16,
                fontWeight: FontWeight.bold,
                letterSpacing: 3,
                shadows: [Shadow(color: AppColors.neonCyan, blurRadius: 10)],
              ),
            ),
            const SizedBox(height: 4),
            Text(
              'github.com/falcon0x1',
              style: TextStyle(
                fontFamily: 'ShareTechMono',
                color: AppColors.textSecondary.withValues(alpha: 0.5),
                fontSize: 10,
                decoration: TextDecoration.underline,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
