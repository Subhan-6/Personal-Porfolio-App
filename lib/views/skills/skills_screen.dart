import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../viewmodels/skills_viewmodel.dart';
import '../../widgets/animated_skill_card.dart';

class SkillsScreen extends StatelessWidget {
  const SkillsScreen({super.key});

  @override
  Widget build(BuildContext ctx) {
    // Register SkillsViewModel — loads skills via onInit()
    final vm = Get.put(SkillsViewModel());

    return Scaffold(
      appBar: AppBar(title: const Text('Skills'), centerTitle: true),
      body: Expanded(
        child: Obx(() => GridView.builder(
          padding: const EdgeInsets.all(20),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,   // 2 columns
            crossAxisSpacing: 14,
            mainAxisSpacing: 14,
            childAspectRatio: 1.15,
          ),
          itemCount: vm.skills.length,
          itemBuilder: (_, i) => AnimatedSkillCard(
            skill: vm.skills[i], // Pass model — no logic in widget
            index: i,            // Used for staggered entry delay
          ),
        )),
      ),
    );
  }
}
