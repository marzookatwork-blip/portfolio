import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../core/constants/app_constants.dart';
import '../../core/theme/app_colors.dart';
import '../../core/utils/responsive.dart';
import '../common/glass_card.dart';
import '../common/section_wrapper.dart';

class ResumeSection extends StatelessWidget {
  final Key sectionKey;
  const ResumeSection({required this.sectionKey, super.key});

  Future<void> _download() async {
    final uri = Uri.parse('${Uri.base}assets/${AppConstants.resumeAssetPath}');
    if (await canLaunchUrl(uri)) await launchUrl(uri, webOnlyWindowName: '_blank');
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isMobile = Responsive.isMobile(context);

    return SectionWrapper(
      sectionKey: sectionKey,
      child: GlassCard(
        padding: EdgeInsets.all(isMobile ? 32 : 56),
        child: Flex(
          direction: isMobile ? Axis.vertical : Axis.horizontal,
          crossAxisAlignment: isMobile ? CrossAxisAlignment.center : CrossAxisAlignment.center,
          children: [
            _wrapFlexible(
              isMobile: isMobile,
              child: Column(
                crossAxisAlignment: isMobile ? CrossAxisAlignment.center : CrossAxisAlignment.start,
                children: [
                  Text(
                    'My Resume',
                    textAlign: isMobile ? TextAlign.center : TextAlign.start,
                    style: theme.textTheme.headlineMedium,
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'Explore my complete professional journey and technical experience.',
                    textAlign: isMobile ? TextAlign.center : TextAlign.start,
                    style: theme.textTheme.bodyLarge?.copyWith(
                      color: theme.textTheme.bodyLarge?.color?.withOpacity(0.72),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(width: isMobile ? 0 : 32, height: isMobile ? 28 : 0),
            ElevatedButton.icon(
              onPressed: _download,
              icon: const Icon(Icons.picture_as_pdf_rounded, size: 18),
              label: const Text('Download Resume'),
            ),
          ],
        ),
      ).animate().fadeIn(duration: 500.ms).slideY(begin: 0.1, end: 0),
    );
  }
}

/// On desktop the text block should grow inside the Row; on mobile the
/// Flex is vertical and unconstrained, so it's returned as-is instead of
/// an invalid zero-flex Expanded.
Widget _wrapFlexible({required bool isMobile, required Widget child}) {
  return isMobile ? child : Expanded(flex: 3, child: child);
}
