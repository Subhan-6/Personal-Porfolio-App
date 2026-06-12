import 'package:get/get.dart';
import '../models/skill_model.dart';

class SkillsViewModel extends GetxController {

  // Reactive list — Obx in view rebuilds when this changes
  final RxList<SkillModel> skills = <SkillModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    // ✅ Load immediately on init — no async delay
    _loadSkills();
  }

  void _loadSkills() {
    // Directly assign — no Future.delayed needed for static data
    skills.assignAll([
      const SkillModel(name: 'Flutter',   emoji: '💙', level: 0.95),
      const SkillModel(name: 'Dart',      emoji: '🎯', level: 0.92),
      const SkillModel(name: 'Firebase',  emoji: '🔥', level: 0.85),
      const SkillModel(name: 'GetX',      emoji: '⚡', level: 0.88),
      const SkillModel(name: 'Bloc',      emoji: '🧱', level: 0.80),
      const SkillModel(name: 'REST APIs', emoji: '🌐', level: 0.82),
      const SkillModel(name: 'Git',       emoji: '🐙', level: 0.78),
      const SkillModel(name: 'UI/UX',     emoji: '🎨', level: 0.75),
    ]);
  }
}