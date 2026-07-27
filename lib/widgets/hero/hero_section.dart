import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../core/constants/app_constants.dart';
import '../../core/theme/app_colors.dart';
import '../../core/utils/responsive.dart';
import '../common/section_wrapper.dart';
import '../common/skill_badge.dart';
import 'phone_mockup.dart';

class HeroSection extends StatelessWidget {
  final Key sectionKey;
  final VoidCallback onViewProjects;

  const HeroSection({required this.sectionKey, required this.onViewProjects, super.key});

  Future<void> _launch(String url) async {
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) await launchUrl(uri, webOnlyWindowName: '_blank');
  }

  @override
  Widget build(BuildContext context) {
    final isDesktop = Responsive.isDesktop(context);

    return SectionWrapper(
      sectionKey: sectionKey,
      verticalPadding: EdgeInsets.symmetric(
        horizontal: Responsive.pagePadding(context),
        vertical: context.responsive(mobile: 48.0, tablet: 64.0, desktop: 40.0),
      ),
      child: Stack(
        children: [
          Positioned.fill(child: IgnorePointer(child: _BackgroundGlow())),
          isDesktop
              ? IntrinsicHeight(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Expanded(flex: 6, child: _HeroText(onViewProjects: onViewProjects, launch: _launch)),
                      const SizedBox(width: 48),
                      const Expanded(flex: 5, child: Center(child: PhoneMockup())),
                    ],
                  ),
                )
              : Column(
                  children: [
                    _HeroText(onViewProjects: onViewProjects, launch: _launch),
                    const SizedBox(height: 48),
                    const PhoneMockup(scale: 0.85),
                  ],
                ),
        ],
      ),
    );
  }
}

class _BackgroundGlow extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 600,
      decoration: const BoxDecoration(gradient: AppColors.heroGlow),
    );
  }
}

class _HeroText extends StatelessWidget {
  final VoidCallback onViewProjects;
  final Future<void> Function(String) launch;

  const _HeroText({required this.onViewProjects, required this.launch});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isMobile = Responsive.isMobile(context);
    final crossAlign = isMobile ? CrossAxisAlignment.center : CrossAxisAlignment.start;
    final textAlign = isMobile ? TextAlign.center : TextAlign.start;

    return Column(
      crossAxisAlignment: crossAlign,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
          decoration: BoxDecoration(
            color: AppColors.primary.withOpacity(0.12),
            borderRadius: BorderRadius.circular(30),
            border: Border.all(color: AppColors.primary.withOpacity(0.3)),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 8,
                height: 8,
                decoration: const BoxDecoration(color: AppColors.secondary, shape: BoxShape.circle),
              ),
              const SizedBox(width: 8),
              Text(
                'Available for new opportunities',
                style: theme.textTheme.bodySmall?.copyWith(fontWeight: FontWeight.w600),
              ),
            ],
          ),
        ).animate().fadeIn(duration: 500.ms).slideY(begin: 0.3, end: 0),
        const SizedBox(height: 28),
        Text(
          'Hi, I\'m ${AppConstants.name}',
          textAlign: textAlign,
          style: (isMobile ? theme.textTheme.displaySmall : theme.textTheme.displayLarge),
        ).animate().fadeIn(delay: 100.ms, duration: 600.ms).slideY(begin: 0.3, end: 0),
        const SizedBox(height: 8),
        ShaderMask(
          shaderCallback: (bounds) => AppColors.primaryGradient.createShader(bounds),
          child: Text(
            AppConstants.title,
            textAlign: textAlign,
            style: (isMobile ? theme.textTheme.headlineMedium : theme.textTheme.headlineLarge)
                ?.copyWith(color: Colors.white),
          ),
        ).animate().fadeIn(delay: 200.ms, duration: 600.ms).slideY(begin: 0.3, end: 0),
        const SizedBox(height: 24),
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 560),
          child: Text(
            AppConstants.heroDescription,
            textAlign: textAlign,
            style: theme.textTheme.bodyLarge?.copyWith(
              color: theme.textTheme.bodyLarge?.color?.withOpacity(0.72),
            ),
          ),
        ).animate().fadeIn(delay: 300.ms, duration: 600.ms),
        const SizedBox(height: 28),
        Wrap(
          alignment: isMobile ? WrapAlignment.center : WrapAlignment.start,
          spacing: 10,
          runSpacing: 10,
          children: [
            for (final badge in AppConstants.heroBadges) SkillBadge(label: badge),
          ],
        ).animate().fadeIn(delay: 400.ms, duration: 600.ms),
        const SizedBox(height: 36),
        Wrap(
          alignment: isMobile ? WrapAlignment.center : WrapAlignment.start,
          spacing: 16,
          runSpacing: 16,
          children: [
            ElevatedButton.icon(
              onPressed: () => launch('${Uri.base}${AppConstants.resumeAssetPath}'),
              icon: const Icon(Icons.download_rounded, size: 18),
              label: const Text('Download CV'),
            ),
            OutlinedButton.icon(
              onPressed: onViewProjects,
              icon: const Icon(Icons.arrow_forward_rounded, size: 18),
              label: const Text('View Projects'),
            ),
          ],
        ).animate().fadeIn(delay: 500.ms, duration: 600.ms),
        const SizedBox(height: 32),
        Wrap(
          alignment: isMobile ? WrapAlignment.center : WrapAlignment.start,
          spacing: 16,
          children: [
            _SocialIcon(icon: Icons.link_rounded, onTap: () => launch(AppConstants.linkedInUrl)),
            _SocialIcon(icon: Icons.code_rounded, onTap: () => launch(AppConstants.githubUrl)),
            _SocialIcon(icon: Icons.email_rounded, onTap: () => launch('mailto:${AppConstants.email}')),
          ],
        ).animate().fadeIn(delay: 600.ms, duration: 600.ms),
      ],
    );
  }
}

class _SocialIcon extends StatefulWidget {
  final IconData icon;
  final VoidCallback onTap;
  const _SocialIcon({required this.icon, required this.onTap});

  @override
  State<_SocialIcon> createState() => _SocialIconState();
}

class _SocialIconState extends State<_SocialIcon> {
  bool _hovering = false;

  @override
  Widget build(BuildContext context) {
    final brightness = Theme.of(context).brightness;
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hovering = true),
      onExit: (_) => setState(() => _hovering = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          width: 44,
          height: 44,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: _hovering ? AppColors.primary : AppColors.glassFill(brightness),
            border: Border.all(color: AppColors.borderColor(brightness)),
          ),
          child: Icon(widget.icon, size: 20, color: AppColors.textPrimary(brightness)),
        ),
      ),
    );
  }
}
