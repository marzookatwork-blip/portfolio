import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';

/// The small pill used for tech names — hero badges, project stacks,
/// and skill-card chips all share this one implementation.
class SkillBadge extends StatelessWidget {
  final String label;
  final bool filled;

  const SkillBadge({required this.label, this.filled = false, super.key});

  @override
  Widget build(BuildContext context) {
    final brightness = Theme.of(context).brightness;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        gradient: filled ? AppColors.primaryGradient : null,
        color: filled ? null : AppColors.glassFill(brightness),
        borderRadius: BorderRadius.circular(30),
        border: Border.all(
          color: filled ? Colors.transparent : AppColors.borderColor(brightness),
        ),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 13,
          fontWeight: FontWeight.w600,
          color: filled ? Colors.white : AppColors.textSecondary(brightness),
        ),
      ),
    );
  }
}
