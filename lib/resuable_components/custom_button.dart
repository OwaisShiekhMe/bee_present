import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

enum CustomButtonVariant { primary, secondary }

class CustomButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final bool isLoading;
  final double? width;
  final double height;
  final IconData? icon;
  final IconData? suffixIcon;
  final CustomButtonVariant variant;
  final double borderRadius;

  const CustomButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.isLoading = false,
    this.width,
    this.height = 54,
    this.icon,
    this.suffixIcon,
    this.variant = CustomButtonVariant.primary,
    this.borderRadius = AppTheme.radius,
  });

  @override
  Widget build(BuildContext context) {
    final isEnabled = !isLoading && onPressed != null;
    final isPrimary = variant == CustomButtonVariant.primary;

    final Color background;
    final Color foreground;
    final Color accent;
    final BorderSide borderSide;

    if (!isEnabled) {
      background = const Color(0xFFECEAE5);
      foreground = AppColors.inkSubtle;
      accent = AppColors.inkSubtle;
      borderSide = BorderSide.none;
    } else if (isPrimary) {
      background = AppColors.ink;
      foreground = Colors.white;
      accent = AppColors.gold;
      borderSide = BorderSide.none;
    } else {
      background = AppColors.surface;
      foreground = AppColors.ink;
      accent = AppColors.gold;
      borderSide = const BorderSide(color: AppColors.border);
    }

    return SizedBox(
      width: width ?? double.infinity,
      height: height,
      child: Material(
        color: background,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(borderRadius),
          side: borderSide,
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: isEnabled ? onPressed : null,
          splashColor: foreground.withValues(alpha: 0.08),
          highlightColor: foreground.withValues(alpha: 0.04),
          child: Center(
            child: isLoading
                ? SizedBox(
                    width: 22,
                    height: 22,
                    child: CircularProgressIndicator(
                      strokeWidth: 2.4,
                      valueColor: AlwaysStoppedAnimation<Color>(foreground),
                    ),
                  )
                : Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        if (icon != null) ...[
                          Icon(icon, color: foreground, size: 20),
                          const SizedBox(width: 8),
                        ],
                        Flexible(
                          child: Text(
                            text,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              color: foreground,
                              fontSize: 15.5,
                              fontWeight: FontWeight.w700,
                              letterSpacing: 0.1,
                            ),
                          ),
                        ),
                        if (suffixIcon != null) ...[
                          const SizedBox(width: 8),
                          Icon(suffixIcon, color: accent, size: 18),
                        ],
                      ],
                    ),
                  ),
          ),
        ),
      ),
    );
  }
}
