class ProjectItem {
  final String name;
  final String description;
  final List<String> technologies;
  final String? imageAsset;
  final String? githubUrl;
  final String? demoUrl;

  const ProjectItem({
    required this.name,
    required this.description,
    required this.technologies,
    this.imageAsset,
    this.githubUrl,
    this.demoUrl,
  });

  /// Append new work here — the projects grid renders this list directly,
  /// so it scales to any number of future projects without layout changes.
  static const List<ProjectItem> all = [
    ProjectItem(
      name: 'Geepas Mobile Application',
      description:
          'E-commerce mobile application providing product browsing, customer '
          'services, authentication, orders, and product management.',
      technologies: ['Flutter', 'Riverpod', 'GraphQL', 'Firebase'],
    ),
    ProjectItem(
      name: 'Product Registration Platform',
      description:
          'Digital warranty registration platform allowing customers to '
          'register products easily.',
      technologies: ['Flutter Web', 'REST API'],
    ),
    ProjectItem(
      name: 'One QC Inspection Application',
      description: 'Quality inspection and logistics management application.',
      technologies: ['Flutter', 'REST API'],
    ),
  ];
}
