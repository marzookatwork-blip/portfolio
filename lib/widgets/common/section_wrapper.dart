import 'package:flutter/material.dart';
import '../../core/utils/responsive.dart';

/// Wraps every top-level page section with a consistent centered max-width
/// container and vertical rhythm, and exposes the [sectionKey] used by the
/// navbar to scroll to it.
class SectionWrapper extends StatelessWidget {
  final Widget child;
  final Key sectionKey;
  final Color? backgroundColor;
  final EdgeInsetsGeometry? verticalPadding;

  const SectionWrapper({
    required this.sectionKey,
    required this.child,
    this.backgroundColor,
    this.verticalPadding,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      key: sectionKey,
      width: double.infinity,
      color: backgroundColor,
      padding: verticalPadding ??
          EdgeInsets.symmetric(
            horizontal: Responsive.pagePadding(context),
            vertical: context.responsive(mobile: 56.0, tablet: 72.0, desktop: 100.0),
          ),
      child: Center(
        child: ConstrainedBox(
          constraints: BoxConstraints(maxWidth: Responsive.contentMaxWidth(context)),
          child: SizedBox(width: double.infinity, child: child),
        ),
      ),
    );
  }
}

/// A small eyebrow + heading combo used to open every section.
class SectionHeading extends StatelessWidget {
  final String eyebrow;
  final String title;
  final String? subtitle;
  final CrossAxisAlignment alignment;

  const SectionHeading({
    required this.eyebrow,
    required this.title,
    this.subtitle,
    this.alignment = CrossAxisAlignment.start,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: alignment,
      children: [
        Text(
          eyebrow.toUpperCase(),
          style: theme.textTheme.labelLarge?.copyWith(
            color: theme.colorScheme.secondary,
            letterSpacing: 3,
          ),
        ),
        const SizedBox(height: 12),
        Text(title, style: theme.textTheme.headlineLarge),
        if (subtitle != null) ...[
          const SizedBox(height: 12),
          SizedBox(
            width: 560,
            child: Text(
              subtitle!,
              style: theme.textTheme.bodyLarge?.copyWith(
                color: theme.textTheme.bodyLarge?.color?.withOpacity(0.7),
              ),
            ),
          ),
        ],
      ],
    );
  }
}
