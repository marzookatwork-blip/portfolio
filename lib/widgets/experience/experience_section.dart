import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../core/theme/app_colors.dart';
import '../../core/utils/responsive.dart';
import '../../models/experience_model.dart';
import '../common/glass_card.dart';
import '../common/section_wrapper.dart';
import '../common/skill_badge.dart';

class ExperienceSection extends StatelessWidget {
  final Key sectionKey;
  const ExperienceSection({required this.sectionKey, super.key});

  @override
  Widget build(BuildContext context) {
    final isMobile = Responsive.isMobile(context);

    return SectionWrapper(
      sectionKey: sectionKey,
      child: Column(
        crossAxisAlignment: isMobile ? CrossAxisAlignment.center : CrossAxisAlignment.start,
        children: [
          SectionHeading(
            eyebrow: 'Experience',
            title: 'Where I\'ve worked',
            alignment: isMobile ? CrossAxisAlignment.center : CrossAxisAlignment.start,
          ),
          const SizedBox(height: 40),
          for (int i = 0; i < ExperienceItem.all.length; i++)
            _TimelineItem(
              item: ExperienceItem.all[i],
              isLast: i == ExperienceItem.all.length - 1,
            ).animate().fadeIn(delay: (i * 120).ms, duration: 500.ms).slideX(begin: -0.05, end: 0),
        ],
      ),
    );
  }
}

class _TimelineItem extends StatelessWidget {
  final ExperienceItem item;
  final bool isLast;

  const _TimelineItem({required this.item, required this.isLast});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final brightness = theme.brightness;
    final isMobile = Responsive.isMobile(context);

    return Padding(
      padding: const EdgeInsets.only(bottom: 32),
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          if (!isLast)
            Positioned(
              left: 7,
              top: 22,
              bottom: -32,
              child: Container(
                width: 2,
                color: AppColors.borderColor(brightness),
              ),
            ),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 16,
                height: 16,
                margin: const EdgeInsets.only(top: 6),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: item.isCurrent ? AppColors.primaryGradient : null,
                  color: item.isCurrent ? null : AppColors.glassFill(brightness),
                  border: Border.all(color: AppColors.primary, width: 2),
                ),
              ),
              SizedBox(width: isMobile ? 12 : 24),
              Expanded(
                child: GlassCard(
                  padding: EdgeInsets.all(isMobile ? 16 : 24),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Wrap(
                        crossAxisAlignment: WrapCrossAlignment.center,
                        spacing: 12,
                        runSpacing: 8,
                        children: [
                          Text(item.position, style: theme.textTheme.titleLarge),
                          if (item.isCurrent)
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 10, vertical: 4),
                              decoration: BoxDecoration(
                                color: AppColors.secondary.withOpacity(0.15),
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Text(
                                'CURRENT',
                                style: theme.textTheme.bodySmall?.copyWith(
                                  color: AppColors.secondary,
                                  fontWeight: FontWeight.w700,
                                  letterSpacing: 1,
                                ),
                              ),
                            ),
                        ],
                      ),
                      const SizedBox(height: 6),
                      Text(
                        item.company,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: theme.colorScheme.primary,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        item.duration,
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: AppColors.textMuted(brightness),
                        ),
                      ),
                      const SizedBox(height: 16),
                      for (final resp in item.responsibilities)
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 4),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Padding(
                                padding: const EdgeInsets.only(top: 7),
                                child: Container(
                                  width: 5,
                                  height: 5,
                                  decoration: BoxDecoration(
                                    color: AppColors.secondary,
                                    borderRadius: BorderRadius.circular(3),
                                  ),
                                ),
                              ),
                              const SizedBox(width: 10),
                              Expanded(
                                child:
                                    Text(resp, style: theme.textTheme.bodyMedium),
                              ),
                            ],
                          ),
                        ),
                      if (item.technologies.isNotEmpty) ...[
                        const SizedBox(height: 16),
                        Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: [
                            for (final tech in item.technologies)
                              SkillBadge(label: tech),
                          ],
                        ),
                      ],
                    ],
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
