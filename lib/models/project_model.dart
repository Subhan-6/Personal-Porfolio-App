import 'package:flutter/material.dart';

class ProjectModel {
  final String title;         // Project name
  final String description;   // Short description
  final String emoji;         // Thumbnail emoji icon
  final String tag;           // Category label (e.g. "Productivity")
  final List<String> techs;   // Tech stack chips
  final Color gradientStart;  // Card header gradient start color
  final Color gradientEnd;    // Card header gradient end color

  const ProjectModel({
    required this.title,
    required this.description,
    required this.emoji,
    required this.tag,
    required this.techs,
    required this.gradientStart,
    required this.gradientEnd,
  });
}