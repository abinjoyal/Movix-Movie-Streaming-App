import 'package:flutter/material.dart';
import '../../../../core/colors/app_colors.dart';
import '../../../../core/extensions/context_extensions.dart';

class ProfileMenuItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final String? trailingValue;
  final bool showSwitch;
  final bool switchValue;
  final ValueChanged<bool>? onSwitchChanged;
  final VoidCallback? onTap;
  final bool isDestructive;
  final bool showChevron;

  const ProfileMenuItem({
    super.key,
    required this.icon,
    required this.title,
    this.trailingValue,
    this.showSwitch = false,
    this.switchValue = false,
    this.onSwitchChanged,
    this.onTap,
    this.isDestructive = false,
    this.showChevron = true,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = context.isDarkMode;
    final textColor = isDestructive
        ? AppColors.primaryRed
        : isDark
            ? Colors.white
            : const Color(0xFF1F1F1F);
    final iconColor = isDestructive
        ? AppColors.primaryRed
        : isDark
            ? Colors.white
            : const Color(0xFF1F1F1F);
    final trailingColor =
        isDark ? const Color(0xFF9E9E9E) : const Color(0xFF757575);

    return InkWell(
      onTap: showSwitch ? () => onSwitchChanged?.call(!switchValue) : onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 14.0),
        child: Row(
          children: [
            // Leading Icon
            Icon(
              icon,
              size: 24,
              color: iconColor,
            ),
            const SizedBox(width: 16),

            // Title
            Expanded(
              child: Text(
                title,
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                  color: textColor,
                  letterSpacing: -0.2,
                ),
              ),
            ),

            // Trailing Value if provided (e.g. "English (US)")
            if (trailingValue != null) ...[
              Text(
                trailingValue!,
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                  color: trailingColor,
                ),
              ),
              const SizedBox(width: 8),
            ],

            // Switch toggle (for Dark Mode) or Chevron Arrow
            if (showSwitch)
              Transform.scale(
                scale: 0.85,
                child: Switch(
                  value: switchValue,
                  onChanged: onSwitchChanged,
                  activeThumbColor: AppColors.primaryRed,
                  activeTrackColor: AppColors.primaryRed.withValues(alpha: 0.4),
                  inactiveThumbColor: Colors.grey.shade400,
                  inactiveTrackColor: isDark
                      ? const Color(0xFF333342)
                      : const Color(0xFFE0E0E0),
                ),
              )
            else if (showChevron)
              Icon(
                Icons.arrow_forward_ios_rounded,
                size: 15,
                color: isDark ? Colors.white38 : const Color(0xFFBDBDBD),
              ),
          ],
        ),
      ),
    );
  }
}

