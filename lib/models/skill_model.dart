class SkillModel {
  final String name;   // Skill name (e.g. "Flutter")
  final String emoji;  // Visual icon
  final double level;  // Proficiency 0.0 → 1.0 (used in progress bar)

  const SkillModel({
    required this.name,
    required this.emoji,
    required this.level,
  });
}

