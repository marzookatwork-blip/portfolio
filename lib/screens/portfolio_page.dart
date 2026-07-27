import 'package:flutter/material.dart';
import '../core/theme/app_theme.dart';
import '../widgets/navbar/navbar_widget.dart';
import '../widgets/hero/hero_section.dart';
import '../widgets/about/about_section.dart';
import '../widgets/skills/skills_section.dart';
import '../widgets/experience/experience_section.dart';
import '../widgets/projects/projects_section.dart';
import '../widgets/resume/resume_section.dart';
import '../widgets/contact/contact_section.dart';
import '../widgets/footer/footer_widget.dart';

/// The single scrolling page that hosts every portfolio section.
/// Section keys are used both as [RenderObject] anchors for scroll-to-nav
/// and, indirectly, as stable widget identities for the animated sections.
class PortfolioPage extends StatefulWidget {
  final ThemeController themeController;
  const PortfolioPage({required this.themeController, super.key});

  @override
  State<PortfolioPage> createState() => _PortfolioPageState();
}

class _PortfolioPageState extends State<PortfolioPage> {
  final ScrollController _scrollController = ScrollController();

  final _homeKey = GlobalKey();
  final _aboutKey = GlobalKey();
  final _skillsKey = GlobalKey();
  final _experienceKey = GlobalKey();
  final _projectsKey = GlobalKey();
  final _resumeKey = GlobalKey();
  final _contactKey = GlobalKey();

  int _activeIndex = 0;

  late final List<GlobalKey> _sectionKeys = [
    _homeKey,
    _aboutKey,
    _skillsKey,
    _experienceKey,
    _projectsKey,
    _resumeKey,
    _contactKey,
  ];

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_updateActiveSectionOnScroll);
  }

  @override
  void dispose() {
    _scrollController.removeListener(_updateActiveSectionOnScroll);
    _scrollController.dispose();
    super.dispose();
  }

  void _updateActiveSectionOnScroll() {
    // Determine which section is currently nearest the top of the viewport
    // so the navbar highlight stays in sync with manual scrolling too.
    double closestDistance = double.infinity;
    int closestIndex = _activeIndex;

    for (int i = 0; i < _sectionKeys.length; i++) {
      final context = _sectionKeys[i].currentContext;
      if (context == null) continue;
      final box = context.findRenderObject() as RenderBox?;
      if (box == null) continue;
      final position = box.localToGlobal(Offset.zero).dy;
      final distance = position.abs();
      if (position <= 120 && distance < closestDistance) {
        closestDistance = distance;
        closestIndex = i;
      }
    }

    if (closestIndex != _activeIndex) {
      setState(() => _activeIndex = closestIndex);
    }
  }

  void _scrollToSection(int index) {
    final targetContext = _sectionKeys[index].currentContext;
    if (targetContext == null) return;
    Scrollable.ensureVisible(
      targetContext,
      duration: const Duration(milliseconds: 600),
      curve: Curves.easeInOutCubic,
    );
    setState(() => _activeIndex = index);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      endDrawer: NavDrawer(onNavTap: _scrollToSection, activeIndex: _activeIndex),
      appBar: NavbarWidget(
        themeController: widget.themeController,
        onNavTap: _scrollToSection,
        activeIndex: _activeIndex,
      ),
      body: SingleChildScrollView(
        controller: _scrollController,
        physics: const ClampingScrollPhysics(),
        child: Column(
          children: [
            HeroSection(
              sectionKey: _homeKey,
              onViewProjects: () => _scrollToSection(4),
            ),
            AboutSection(sectionKey: _aboutKey),
            SkillsSection(sectionKey: _skillsKey),
            ExperienceSection(sectionKey: _experienceKey),
            ProjectsSection(sectionKey: _projectsKey),
            ResumeSection(sectionKey: _resumeKey),
            ContactSection(sectionKey: _contactKey),
            const FooterWidget(),
          ],
        ),
      ),
    );
  }
}
