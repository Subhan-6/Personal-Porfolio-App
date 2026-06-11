import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../core/theme/app_theme.dart';
import '../../viewmodels/projects_viewmodel.dart';
import '../../widgets/animated_project_card.dart';

class ProjectsScreen extends StatelessWidget {
  const ProjectsScreen({super.key});

  @override
  Widget build(BuildContext ctx) {
    // Register ProjectsViewModel — auto-loads data via onInit()
    final vm = Get.put(ProjectsViewModel());

    return Scaffold(
      appBar: AppBar(title: const Text('Projects'), centerTitle: true),
      body: Obx(() {
        // Show spinner while projects are loading
        if (vm.isLoading.value) {
          return const Center(
            child: CircularProgressIndicator(color: AppTheme.accent2));
        }
        // Once loaded, render animated project cards
        return ListView.builder(
          padding: const EdgeInsets.all(20),
          itemCount: vm.projects.length,
          itemBuilder: (_, i) => Padding(
            padding: const EdgeInsets.only(bottom: 20),
            child: AnimatedProjectCard(
              project: vm.projects[i], // Pass model — no logic in widget
              index: i,                // Used for staggered entry delay
            ),
          ),
        );
      }),
    );
  }
}
