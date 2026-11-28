class ProjectItem {
  final String name;
  final String description;
  final List<String> technologies;
  final String? imageAsset;
  final String? githubUrl;
  final String? demoUrl;
  final String? appStoreUrl;
  final String? playStoreUrl;

  const ProjectItem({
    required this.name,
    required this.description,
    required this.technologies,
    this.imageAsset,
    this.githubUrl,
    this.demoUrl,
    this.appStoreUrl,
    this.playStoreUrl,
  });

  /// Add new projects here. The projects grid automatically
  /// renders all items without requiring layout changes.
  static const List<ProjectItem> all = [
    ProjectItem(
      name: 'WesternGroup Sale',
      description:
          'Enterprise sales management application developed for Western '
          'Group sales executives, supporting sales operations, customer '
          'management, stock information, and business workflows.',
      technologies: [
        'Flutter',
        'Dart',
        'Provider',
        'SQLite',
        'REST API',
        'SOAP API',
      ],
      appStoreUrl:
          'https://apps.apple.com/ae/app/westerngroup-sale/id6757627709',
    ),
    ProjectItem(
      name: 'Geepas Mobile Application',
      description:
          'Official Geepas UAE e-commerce application featuring product '
          'browsing, collections, customer authentication, shopping cart, '
          'checkout, and order management through Shopify integration.',
      technologies: [
        'Flutter',
        'Dart',
        'Riverpod',
        'GoRouter',
        'GraphQL',
        'Shopify API',
        'Hive',
        'Firebase',
      ],
      appStoreUrl: 'https://apps.apple.com/ae/app/geepas-uae/id6837645886',
      playStoreUrl:
          'https://play.google.com/store/apps/details?id=com.westerninternational.geepasuae',
    ),
    ProjectItem(
      name: 'ONE QC Inspection Application',
      description:
          'Quality control and inspection management application designed '
          'to streamline product inspections, purchase order verification, '
          'approval workflows, and shipment quality management.',
      technologies: [
        'Flutter',
        'Dart',
        'Provider',
        'REST API',
        'SQLite',
      ],
      playStoreUrl:
          'https://play.google.com/store/apps/details?id=com.markandsave.oneqc',
    ),
    ProjectItem(
      name: 'Product Registration Platform',
      description:
          'Digital product warranty registration platform that enables '
          'customers to register their purchased products and manage '
          'warranty information through a user-friendly web experience.',
      technologies: [
        'Flutter',
        'Dart',
        'Flutter Web',
        'REST API',
      ],
    ),
  ];
}
