import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

class BrandHeader extends StatelessWidget {
  const BrandHeader({super.key, this.compact = false});

  final bool compact;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final tileSize = compact ? 56.0 : 76.0;

    return Column(
      children: [
        Container(
          width: tileSize,
          height: tileSize,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: AppColors.surfaceCream,
            borderRadius: BorderRadius.circular(compact ? 18 : 22),
            border: Border.all(color: AppColors.goldBorder),
            boxShadow: [
              BoxShadow(
                color: AppColors.gold.withValues(alpha: 0.12),
                blurRadius: 18,
                offset: const Offset(0, 6),
              ),
            ],
          ),
          child: Image.asset(
            'images/logo.png',
            width: compact ? 34 : 46,
            height: compact ? 34 : 46,
            fit: BoxFit.contain,
          ),
        ),
        SizedBox(height: compact ? 12 : 18),
        Text(
          'Bee Present',
          style: textTheme.titleLarge?.copyWith(
            fontSize: compact ? 19 : 21,
            fontWeight: FontWeight.w800,
            letterSpacing: -0.4,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          'Be here. Bee present.',
          style: textTheme.bodySmall?.copyWith(fontSize: 13),
        ),
      ],
    );
  }
}
