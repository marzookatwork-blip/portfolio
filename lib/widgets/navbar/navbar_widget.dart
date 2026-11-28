import 'dart:ui';
import 'package:flutter/material.dart';
import '../../core/constants/app_constants.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_theme.dart';
import '../../core/utils/responsive.dart';

/// Sticky top navigation. Desktop shows the full link row; mobile collapses
/// to a hamburger that opens [NavDrawer]. Scroll targets are passed in as
/// callbacks from the parent screen, which owns the section keys.
class NavbarWidget extends StatelessWidget implements PreferredSizeWidget {
  final ThemeController themeController;
  final void Function(int index) onNavTap;
  final int activeIndex;

  const NavbarWidget({
    required this.themeController,
    required this.onNavTap,
    required this.activeIndex,
    super.key,
  });

  @override
  Size get preferredSize => const Size.fromHeight(76);

  @override
  Widget build(BuildContext context) {
    final brightness = Theme.of(context).brightness;
    final showFullNavigation = MediaQuery.sizeOf(context).width >= 900;

    return ClipRRect(
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
        child: Container(
          height: preferredSize.height,
          padding:
              EdgeInsets.symmetric(horizontal: Responsive.pagePadding(context)),
          decoration: BoxDecoration(
            color: AppColors.background(brightness).withOpacity(0.72),
            border: Border(
                bottom: BorderSide(color: AppColors.borderColor(brightness))),
          ),
          child: Row(
            children: [
              _Logo(brightness: brightness),
              const Spacer(),
              if (showFullNavigation) ...[
                for (int i = 0; i < AppConstants.navSections.length; i++)
                  _NavLink(
                    label: AppConstants.navSections[i],
                    active: activeIndex == i,
                    onTap: () => onNavTap(i),
                  ),
                const SizedBox(width: 8),
              ],
              _ThemeToggle(controller: themeController),
              if (!showFullNavigation) ...[
                const SizedBox(width: 4),
                Builder(
                  builder: (ctx) => IconButton(
                    icon: const Icon(Icons.menu_rounded),
                    onPressed: () => Scaffold.of(ctx).openEndDrawer(),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _Logo extends StatelessWidget {
  final Brightness brightness;
  const _Logo({required this.brightness});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        ShaderMask(
          shaderCallback: (bounds) =>
              AppColors.primaryGradient.createShader(bounds),
          child: Text(
            AppConstants.name,
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.w800,
                  color: Colors.white,
                  letterSpacing: -0.5,
                ),
          ),
        ),
        Container(
          margin: const EdgeInsets.only(left: 2),
          width: 6,
          height: 6,
          decoration: const BoxDecoration(
              color: AppColors.secondary, shape: BoxShape.circle),
        ),
      ],
    );
  }
}

class _NavLink extends StatefulWidget {
  final String label;
  final bool active;
  final VoidCallback onTap;

  const _NavLink(
      {required this.label, required this.active, required this.onTap});

  @override
  State<_NavLink> createState() => _NavLinkState();
}

class _NavLinkState extends State<_NavLink> {
  bool _hovering = false;

  @override
  Widget build(BuildContext context) {
    final brightness = Theme.of(context).brightness;
    final highlight = widget.active || _hovering;
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hovering = true),
      onExit: (_) => setState(() => _hovering = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14),
          child: AnimatedDefaultTextStyle(
            duration: const Duration(milliseconds: 150),
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: highlight
                  ? AppColors.textPrimary(brightness)
                  : AppColors.textSecondary(brightness),
            ),
            child: Text(widget.label),
          ),
        ),
      ),
    );
  }
}

class _ThemeToggle extends StatelessWidget {
  final ThemeController controller;
  const _ThemeToggle({required this.controller});

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: controller,
      builder: (context, _) {
        return IconButton(
          tooltip: controller.isDark
              ? 'Switch to light theme'
              : 'Switch to dark theme',
          onPressed: controller.toggle,
          icon: Icon(controller.isDark
              ? Icons.light_mode_rounded
              : Icons.dark_mode_rounded),
        );
      },
    );
  }
}

/// Slide-out drawer for mobile navigation.
class NavDrawer extends StatelessWidget {
  final void Function(int index) onNavTap;
  final int activeIndex;

  const NavDrawer(
      {required this.onNavTap, required this.activeIndex, super.key});

  @override
  Widget build(BuildContext context) {
    final brightness = Theme.of(context).brightness;
    return Drawer(
      backgroundColor: AppColors.surface(brightness),
      child: SafeArea(
        child: ListView(
          padding: const EdgeInsets.symmetric(vertical: 32, horizontal: 8),
          children: [
            for (int i = 0; i < AppConstants.navSections.length; i++)
              ListTile(
                title: Text(
                  AppConstants.navSections[i],
                  style: TextStyle(
                    fontWeight:
                        activeIndex == i ? FontWeight.w700 : FontWeight.w500,
                    color: activeIndex == i
                        ? AppColors.primary
                        : AppColors.textPrimary(brightness),
                  ),
                ),
                onTap: () {
                  Navigator.of(context).pop();
                  onNavTap(i);
                },
              ),
          ],
        ),
      ),
    );
  }
}
