import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../models/project_model.dart';

class ProjectsViewModel extends GetxController {

  /// True while projects are being fetched
  final isLoading = true.obs;

  /// Reactive list of projects — view rebuilds when this changes
  final RxList<ProjectModel> projects = <ProjectModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    loadProjects(); // Fetch projects when controller is created
  }

  /// Simulates an async data fetch (swap with Firestore/REST API later)
  Future<void> loadProjects() async {
    isLoading.value = true;
    await Future.delayed(const Duration(milliseconds: 300)); // Simulated network delay
    projects.assignAll(_projectData); // Populate reactive list
    isLoading.value = false;
  }

  // ── Static project data ──────────────────────────────────
  // In production: replace with FirebaseFirestore.instance.collection('projects').get()
  static const _projectData = [
    ProjectModel(
      title: 'Todo App',
      description: 'A clean task manager with real-time Firebase sync, categories, priorities & smooth animations.',
      emoji: '✅', tag: 'Productivity',
      techs: ['Flutter', 'GetX', 'Firebase', 'Firestore'],
      gradientStart: Color(0xFF1E1B4B),
      gradientEnd:   Color(0xFF312E81),
    ),
    ProjectModel(
      title: 'Weather App',
      description: 'Live weather forecasts with animated conditions, location-based updates & dynamic UI.',
      emoji: '⛅', tag: 'Utility',
      techs: ['Flutter', 'Bloc', 'REST API', 'Geolocator'],
      gradientStart: Color(0xFF0C4A6E),
      gradientEnd:   Color(0xFF075985),
    ),
    ProjectModel(
      title: 'E-Commerce Store',
      description: 'Full-featured shopping app with cart, auth, order tracking & payment integration.',
      emoji: '🛍️', tag: 'E-Commerce',
      techs: ['Flutter', 'GetX', 'Firebase', 'Stripe'],
      gradientStart: Color(0xFF1A1A2E),
      gradientEnd:   Color(0xFF7C3AED),
    ),
    ProjectModel(
      title: 'Calculator App',
      description: 'A sleek calculator with advanced functions, dark mode & intuitive UI.',
      emoji: '🧮', tag: 'Utility',
      techs: ['Flutter' ],
      gradientStart: Color(0xFF1E1B4B),
      gradientEnd:   Color(0xFF312E81),
    ),
  ];
}