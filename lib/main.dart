import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:responsive_framework/responsive_framework.dart';
import 'core/theme/app_theme.dart';
import 'screens/portfolio_page.dart';

void main() {
  runApp(const MarzookPortfolioApp());
}

class MarzookPortfolioApp extends StatefulWidget {
  const MarzookPortfolioApp({super.key});

  @override
  State<MarzookPortfolioApp> createState() => _MarzookPortfolioAppState();
}

class _MarzookPortfolioAppState extends State<MarzookPortfolioApp> {
  final ThemeController _themeController = ThemeController();

  late final GoRouter _router = GoRouter(
    routes: [
      GoRoute(
        path: '/',
        builder: (context, state) => PortfolioPage(themeController: _themeController),
      ),
    ],
  );

  @override
  void initState() {
    super.initState();
    _themeController.addListener(_onThemeChanged);
  }

  @override
  void dispose() {
    _themeController.removeListener(_onThemeChanged);
    super.dispose();
  }

  void _onThemeChanged() => setState(() {});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Marzook — Senior Mobile Application Developer',
      debugShowCheckedModeBanner: false,
      themeMode: _themeController.mode,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      routerConfig: _router,
      builder: (context, child) => ResponsiveBreakpoints.builder(
        child: BouncingScrollWrapper.builder(context, child!),
        breakpoints: const [
          Breakpoint(start: 0, end: 599, name: MOBILE),
          Breakpoint(start: 600, end: 1023, name: TABLET),
          Breakpoint(start: 1024, end: 1439, name: DESKTOP),
          Breakpoint(start: 1440, end: double.infinity, name: '4K'),
        ],
      ),
    );
  }
}
