import 'package:flutter/material.dart';

class SkillCategory {
  final String title;
  final IconData icon;
  final List<String> skills;

  const SkillCategory({
    required this.title,
    required this.icon,
    required this.skills,
  });

  static const List<SkillCategory> all = [
    SkillCategory(
      title: 'Mobile Development',
      icon: Icons.phone_iphone_rounded,
      skills: ['Flutter', 'Dart', 'Android', 'Kotlin', 'Java', 'Swift', 'React Native'],
    ),
    SkillCategory(
      title: 'Architecture',
      icon: Icons.account_tree_rounded,
      skills: ['Clean Architecture', 'MVVM', 'BLoC', 'Riverpod', 'Provider', 'GetX'],
    ),
    SkillCategory(
      title: 'Backend',
      icon: Icons.cloud_rounded,
      skills: ['REST APIs', 'GraphQL', 'Firebase', 'Spring Boot', 'Node.js'],
    ),
    SkillCategory(
      title: 'Database',
      icon: Icons.storage_rounded,
      skills: ['SQLite', 'MySQL', 'PostgreSQL', 'MongoDB'],
    ),
    SkillCategory(
      title: 'Tools',
      icon: Icons.build_rounded,
      skills: ['Git', 'GitHub', 'Bitbucket', 'Docker', 'CI/CD', 'JIRA', 'Firebase Crashlytics'],
    ),
  ];
}
