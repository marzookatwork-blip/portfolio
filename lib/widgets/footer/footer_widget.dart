import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../core/constants/app_constants.dart';
import '../../core/theme/app_colors.dart';
import '../../core/utils/responsive.dart';

class FooterWidget extends StatelessWidget {
  const FooterWidget({super.key});

  Future<void> _launch(String url) async {
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) await launchUrl(uri, webOnlyWindowName: '_blank');
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final brightness = theme.brightness;
    final isMobile = Responsive.isMobile(context);

    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        horizontal: Responsive.pagePadding(context),
        vertical: 32,
      ),
      decoration: BoxDecoration(
        border: Border(top: BorderSide(color: AppColors.borderColor(brightness))),
      ),
      child: Flex(
        direction: isMobile ? Axis.vertical : Axis.horizontal,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: isMobile ? CrossAxisAlignment.center : CrossAxisAlignment.center,
        children: [
          Column(
            crossAxisAlignment: isMobile ? CrossAxisAlignment.center : CrossAxisAlignment.start,
            children: [
              Text('© 2026 ${AppConstants.name}', style: theme.textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w700)),
              const SizedBox(height: 4),
              Text(
                AppConstants.title,
                style: theme.textTheme.bodySmall?.copyWith(color: AppColors.textMuted(brightness)),
              ),
            ],
          ),
          if (isMobile) const SizedBox(height: 20),
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              IconButton(
                icon: const Icon(Icons.link_rounded, size: 20),
                onPressed: () => _launch(AppConstants.linkedInUrl),
              ),
              IconButton(
                icon: const Icon(Icons.code_rounded, size: 20),
                onPressed: () => _launch(AppConstants.githubUrl),
              ),
              IconButton(
                icon: const Icon(Icons.email_rounded, size: 20),
                onPressed: () => _launch('mailto:${AppConstants.email}'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
