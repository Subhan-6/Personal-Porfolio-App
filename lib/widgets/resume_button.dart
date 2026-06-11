import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../core/theme/app_theme.dart';

class ResumeButton extends StatelessWidget {
  final Future<void> Function() onTap; // Async action from ViewModel
  final RxBool isLoading;              // Reactive flag from ViewModel

  const ResumeButton({super.key, required this.onTap, required this.isLoading});

  @override
  Widget build(BuildContext ctx) =>
    // Obx ensures button rebuilds when isLoading changes
    Obx(() => GestureDetector(
      onTap: isLoading.value ? null : onTap, // Disabled while loading
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        width: double.infinity,
        padding: const EdgeInsets.symmetric(vertical: 14),
        decoration: BoxDecoration(
          color: AppTheme.bg3,
          // Border highlights when loading
          border: Border.all(color: isLoading.value ? AppTheme.accent2 : AppTheme.border),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
          // Show spinner while loading, download icon otherwise
          if (isLoading.value)
            const SizedBox(width: 18, height: 18,
              child: CircularProgressIndicator(strokeWidth: 2, color: AppTheme.accent2))
          else
            const Icon(Icons.download_rounded, color: AppTheme.accent2, size: 20),
          const SizedBox(width: 10),
          Text(
            isLoading.value ? 'Opening Resume...' : 'Download Resume  📄',
            style: const TextStyle(
              color: AppTheme.textMain, fontWeight: FontWeight.w600, fontSize: 14)),
        ]),
      ),
    ));
}