class ExperienceItem {
  final String position;
  final String company;
  final String duration;
  final List<String> responsibilities;
  final List<String> technologies;
  final bool isCurrent;

  const ExperienceItem({
    required this.position,
    required this.company,
    required this.duration,
    required this.responsibilities,
    this.technologies = const [],
    this.isCurrent = false,
  });

  /// Add future roles here — most recent first. The timeline widget
  /// renders this list directly, so ordering here is display order.
  static const List<ExperienceItem> all = [
    ExperienceItem(
      position: 'Software Developer',
      company: 'Western International Group - Geepas',
      duration: 'July 2025 - Present',
      isCurrent: true,
      responsibilities: [
        'Developing Flutter mobile applications',
        'Creating scalable application architecture',
        'Integrating REST APIs and GraphQL',
        'Improving app performance',
        'Maintaining production applications',
        'Publishing Android and iOS applications',
      ],
      technologies: ['Flutter', 'Dart', 'Riverpod', 'GraphQL', 'Firebase'],
    ),
    // Example placeholder for a previous role — replace with real history.
    // ExperienceItem(
    //   position: 'Mobile Application Developer',
    //   company: 'Previous Company',
    //   duration: 'Jan 2022 - June 2025',
    //   responsibilities: [
    //     'Built and shipped cross-platform apps end to end',
    //   ],
    //   technologies: ['Flutter', 'BLoC', 'REST API'],
    // ),
  ];
}
