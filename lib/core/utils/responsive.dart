import 'package:flutter/material.dart';

/// Breakpoints tuned for the responsive_framework config in main.dart.
/// Use [Responsive.of] anywhere a widget needs to branch on device class
/// without depending on MediaQuery boilerplate at every call site.
enum DeviceType { mobile, tablet, desktop }

class Responsive {
  Responsive._();

  static const double mobileBreakpoint = 600;
  static const double tabletBreakpoint = 1024;

  static DeviceType of(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    if (width < mobileBreakpoint) return DeviceType.mobile;
    if (width < tabletBreakpoint) return DeviceType.tablet;
    return DeviceType.desktop;
  }

  static bool isMobile(BuildContext context) => of(context) == DeviceType.mobile;
  static bool isTablet(BuildContext context) => of(context) == DeviceType.tablet;
  static bool isDesktop(BuildContext context) => of(context) == DeviceType.desktop;

  /// Horizontal page padding that scales with device class.
  static double pagePadding(BuildContext context) {
    switch (of(context)) {
      case DeviceType.mobile:
        return 20;
      case DeviceType.tablet:
        return 48;
      case DeviceType.desktop:
        return 96;
    }
  }

  /// Clamp content to a max readable width on very large desktop screens.
  static double contentMaxWidth(BuildContext context) => 1240;
}

/// A simple responsive value picker: `context.responsive(mobile: .., desktop: ..)`.
extension ResponsiveValue on BuildContext {
  T responsive<T>({required T mobile, T? tablet, required T desktop}) {
    final type = Responsive.of(this);
    switch (type) {
      case DeviceType.mobile:
        return mobile;
      case DeviceType.tablet:
        return tablet ?? mobile;
      case DeviceType.desktop:
        return desktop;
    }
  }
}
