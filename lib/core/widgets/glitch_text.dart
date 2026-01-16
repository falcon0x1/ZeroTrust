import 'package:flutter/material.dart';
import '../constants/app_colors.dart';

class GlitchText extends StatelessWidget {
  final String text;
  final TextStyle? style;
  final double glitchOffset;

  const GlitchText(this.text, {super.key, this.style, this.glitchOffset = 2.0});

  @override
  Widget build(BuildContext context) {
    final baseStyle = style ?? Theme.of(context).textTheme.bodyMedium!;

    return Stack(
      children: [
        // Red Channel
        Transform.translate(
          offset: Offset(-glitchOffset, 0),
          child: Text(
            text,
            style: baseStyle.copyWith(
              color: AppColors.critical.withValues(alpha: 0.5),
            ),
          ),
        ),
        // Blue Channel
        Transform.translate(
          offset: Offset(glitchOffset, 0),
          child: Text(
            text,
            style: baseStyle.copyWith(
              color: AppColors.electricBlue.withValues(alpha: 0.5),
            ),
          ),
        ),
        // Main Text
        Text(text, style: baseStyle),
      ],
    );
  }
}
