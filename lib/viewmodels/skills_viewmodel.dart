import 'package:get/get.dart';
import '../models/skill_model.dart';

class SkillsViewModel extends GetxController {

  /// Reactive list of skills — drives the skills grid in the view
  final RxList<SkillModel> skills = <SkillModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    _loadSkills(); // Populate list on controller creation
  }

  /// Loads skill data into the reactive list
  /// Replace with an API call or local JSON if needed
  void _loadSkills() {
    skills.assignAll(const [
      SkillModel(name: 'Flutter',   emoji: '💙', level: 0.95),
      SkillModel(name: 'Dart',      emoji: '🎯', level: 0.92),
      SkillModel(name: 'Firebase',  emoji: '🔥', level: 0.85),
      SkillModel(name: 'GetX',      emoji: '⚡', level: 0.88),
      SkillModel(name: 'Bloc',      emoji: '🧱', level: 0.80),
      SkillModel(name: 'REST APIs', emoji: '🌐', level: 0.82),
      SkillModel(name: 'Git',       emoji: '🐙', level: 0.78),
      SkillModel(name: 'UI/UX',     emoji: '🎨', level: 0.75),
    ]);
  }
}
