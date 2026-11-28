import 'package:flutter/material.dart';

class ResponsiveGrid extends StatelessWidget {
  final int columns;
  final double crossAxisSpacing;
  final double mainAxisSpacing;
  final List<Widget> children;

  const ResponsiveGrid({
    required this.columns,
    required this.children,
    this.crossAxisSpacing = 20,
    this.mainAxisSpacing = 20,
    super.key,
  }) : assert(columns > 0);

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final itemWidth =
            (constraints.maxWidth - crossAxisSpacing * (columns - 1)) /
            columns;

        return Wrap(
          spacing: crossAxisSpacing,
          runSpacing: mainAxisSpacing,
          crossAxisAlignment: WrapCrossAlignment.start,
          children: [
            for (final child in children)
              SizedBox(
                width: itemWidth,
                child: child,
              ),
          ],
        );
      },
    );
  }
}
