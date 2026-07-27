/// Static content for the portfolio. Centralizing copy here means the
/// widget layer stays purely presentational — update your details once,
/// everywhere reflects it.
class AppConstants {
  AppConstants._();

  // Identity
  static const String name = 'Marzook';
  static const String title = 'Senior Mobile Application Developer';
  static const String heroDescription =
      'Senior Mobile Developer with 7+ years of experience building scalable, '
      'high-performance mobile applications using Flutter, Android, and iOS technologies.';
  static const String aboutDescription =
      'I am a passionate mobile application developer focused on creating reliable, '
      'scalable, and beautiful applications. I specialize in Flutter development, '
      'native Android/iOS development, API integration, and application performance optimization.';

  // Contact & socials
  static const String email = 'marzook@example.com';
  static const String linkedInUrl = 'https://linkedin.com/in/marzook';
  static const String githubUrl = 'https://github.com/marzook';
  static const String location = 'Dubai, United Arab Emirates';
  static const String resumeAssetPath = 'assets/resume.pdf';

  static const List<String> heroBadges = [
    'Flutter',
    'Dart',
    'Android',
    'iOS',
    'React Native',
    'Firebase',
    'REST API',
    'GraphQL',
  ];

  static const List<Map<String, String>> aboutStats = [
    {'value': '7+', 'label': 'Years Experience'},
    {'value': 'Flutter', 'label': 'Specialist'},
    {'value': 'Android & iOS', 'label': 'Development'},
    {'value': 'Production', 'label': 'Applications'},
  ];

  // Nav
  static const List<String> navSections = [
    'Home',
    'About',
    'Skills',
    'Experience',
    'Projects',
    'Resume',
    'Contact',
  ];
}
