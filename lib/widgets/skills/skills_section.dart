import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../core/utils/responsive.dart';
import '../../models/skill_model.dart';
import '../common/glass_card.dart';
import '../common/section_wrapper.dart';
import '../common/skill_badge.dart';

class SkillsSection extends StatelessWidget {
  final Key sectionKey;
  const SkillsSection({required this.sectionKey, super.key});

  @override
  Widget build(BuildContext context) {
    final isMobile = Responsive.isMobile(context);
    final columns = context.responsive(mobile: 1, tablet: 2, desktop: 3);

    return SectionWrapper(
      sectionKey: sectionKey,
      child: Column(
        crossAxisAlignment: isMobile ? CrossAxisAlignment.center : CrossAxisAlignment.start,
        children: [
          SectionHeading(
            eyebrow: 'Skills',
            title: 'Technical toolkit',
            subtitle: 'A range of tools and practices refined across production mobile apps.',
            alignment: isMobile ? CrossAxisAlignment.center : CrossAxisAlignment.start,
          ),
          const SizedBox(height: 40),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: SkillCategory.all.length,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: columns,
              crossAxisSpacing: 20,
              mainAxisSpacing: 20,
              childAspectRatio: context.responsive(mobile: 1.1, tablet: 1.0, desktop: 0.95),
            ),
            itemBuilder: (context, index) {
              final category = SkillCategory.all[index];
              final theme = Theme.of(context);
              return GlassCard(
                hoverGlow: true,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: theme.colorScheme.primary.withOpacity(0.15),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Icon(category.icon, color: theme.colorScheme.primary, size: 22),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Text(category.title, style: theme.textTheme.titleMedium),
                        ),
                      ],
                    ),
                    const SizedBox(height: 18),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: [for (final skill in category.skills) SkillBadge(label: skill)],
                    ),
                  ],
                ),
              ).animate().fadeIn(delay: (index * 90).ms, duration: 500.ms).slideY(begin: 0.15, end: 0);
            },
          ),
        ],
      ),
    );
  }
}
