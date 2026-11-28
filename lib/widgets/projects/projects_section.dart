import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../core/theme/app_colors.dart';
import '../../core/utils/responsive.dart';
import '../../models/project_model.dart';
import '../common/glass_card.dart';
import '../common/responsive_grid.dart';
import '../common/section_wrapper.dart';
import '../common/skill_badge.dart';

class ProjectsSection extends StatelessWidget {
  final Key sectionKey;
  const ProjectsSection({required this.sectionKey, super.key});

  Future<void> _launch(String url) async {
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri))
      await launchUrl(uri, webOnlyWindowName: '_blank');
  }

  @override
  Widget build(BuildContext context) {
    final isMobile = Responsive.isMobile(context);
    final columns = context.responsive(mobile: 1, tablet: 2, desktop: 3);

    return SectionWrapper(
      sectionKey: sectionKey,
      child: Column(
        crossAxisAlignment:
            isMobile ? CrossAxisAlignment.center : CrossAxisAlignment.start,
        children: [
          SectionHeading(
            eyebrow: 'Projects',
            title: 'Selected work',
            subtitle: 'A sample of shipped mobile and web applications.',
            alignment:
                isMobile ? CrossAxisAlignment.center : CrossAxisAlignment.start,
          ),
          const SizedBox(height: 40),
          ResponsiveGrid(
            columns: columns,
            children: [
              for (int index = 0; index < ProjectItem.all.length; index++)
                _ProjectCard(
                  project: ProjectItem.all[index],
                  onLaunch: _launch,
                )
                    .animate()
                    .fadeIn(delay: (index * 100).ms, duration: 500.ms)
                    .slideY(begin: 0.15, end: 0),
            ],
          ),
        ],
      ),
    );
  }
}

class _ProjectCard extends StatelessWidget {
  final ProjectItem project;
  final Future<void> Function(String) onLaunch;

  const _ProjectCard({required this.project, required this.onLaunch});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final brightness = theme.brightness;

    return GlassCard(
      hoverGlow: true,
      padding: const EdgeInsets.all(0),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Project preview / mockup placeholder
          Container(
            height: 140,
            width: double.infinity,
            decoration: const BoxDecoration(
              gradient: AppColors.primaryGradient,
              borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(20), topRight: Radius.circular(20)),
            ),
            alignment: Alignment.center,
            child: const Icon(Icons.phone_android_rounded,
                size: 48, color: Colors.white70),
          ),
          Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(project.name, style: theme.textTheme.titleLarge),
                const SizedBox(height: 10),
                Text(
                  project.description,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: AppColors.textSecondary(brightness),
                  ),
                ),
                const SizedBox(height: 16),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    for (final tech in project.technologies)
                      SkillBadge(label: tech)
                  ],
                ),
                const SizedBox(height: 20),
                Wrap(
                  spacing: 4,
                  runSpacing: 4,
                  children: [
                    if (project.githubUrl != null)
                      TextButton.icon(
                        onPressed: () => onLaunch(project.githubUrl!),
                        icon: const Icon(Icons.code_rounded, size: 18),
                        label: const Text('Code'),
                      )
                    else
                      TextButton.icon(
                        onPressed: null,
                        icon: const Icon(Icons.lock_outline_rounded, size: 16),
                        label: const Text('Private'),
                      ),
                    if (project.appStoreUrl != null)
                      TextButton.icon(
                        onPressed: () => onLaunch(project.appStoreUrl!),
                        icon: const Icon(Icons.apple_rounded, size: 18),
                        label: const Text('iOS'),
                      ),
                    if (project.playStoreUrl != null)
                      TextButton.icon(
                        onPressed: () => onLaunch(project.playStoreUrl!),
                        icon: const Icon(Icons.android_rounded, size: 18),
                        label: const Text('Android'),
                      ),
                    if (project.demoUrl != null)
                      TextButton.icon(
                        onPressed: () => onLaunch(project.demoUrl!),
                        icon: const Icon(Icons.open_in_new_rounded, size: 18),
                        label: const Text('Live Demo'),
                      ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
