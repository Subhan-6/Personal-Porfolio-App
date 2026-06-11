import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../core/theme/app_theme.dart';
import '../../viewmodels/contact_viewmodel.dart';
import '../../widgets/resume_button.dart';

class ContactScreen extends StatelessWidget {
  const ContactScreen({super.key});

  @override
  Widget build(BuildContext ctx) {
    // Find already-registered ContactViewModel (registered in HomeScreen)
    final vm = Get.find<ContactViewModel>();

    return Scaffold(
      appBar: AppBar(title: const Text('Contact'), centerTitle: true),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(children: [
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(28),
            decoration: BoxDecoration(
              color: AppTheme.card,
              border: Border.all(color: AppTheme.border),
              borderRadius: BorderRadius.circular(24),
            ),
            child: Column(children: [

              // ── Section heading ──────────────────────────
              ShaderMask(
                shaderCallback: (b) => AppTheme.gradientText.createShader(b),
                child: const Text("Let's Work Together 🚀",
                  style: TextStyle(
                    fontSize: 22, fontWeight: FontWeight.w800, color: Colors.white),
                  textAlign: TextAlign.center)),

              const SizedBox(height: 14),

              // ── Subtext ──────────────────────────────────
              const Text(
                "I'm open to freelance projects, full-time roles & exciting collabs. Let's build something great!",
                style: TextStyle(color: AppTheme.muted, fontSize: 13, height: 1.7),
                textAlign: TextAlign.center),

              const SizedBox(height: 28),

              // ── Contact tiles (data from ViewModel) ─────
              ...vm.contactLinks.map((item) => Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: _ContactTile(
                  icon: IconData(item['icon'], fontFamily: 'MaterialIcons'),
                  label: item['label'],
                  onTap: () => vm.launchLink(item['url']), // ViewModel handles launch
                ),
              )),

              const SizedBox(height: 8),

              // ── Resume button ────────────────────────────
              ResumeButton(
                onTap: vm.downloadResume,
                isLoading: vm.isResumeLoading,
              ),
            ]),
          ),
        ]),
      ),
    );
  }
}

// ── Reusable contact row tile ─────────────────────────────────
class _ContactTile extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const _ContactTile({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext ctx) => GestureDetector(
    onTap: onTap, // Delegate action to ContactViewModel via callback
    child: Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        color: AppTheme.bg,
        border: Border.all(color: AppTheme.border),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(children: [
        Icon(icon, color: AppTheme.accent2, size: 20), // Leading icon
        const SizedBox(width: 12),
        Text(label,
          style: const TextStyle(color: AppTheme.textMain, fontSize: 13, fontWeight: FontWeight.w500)),
        const Spacer(),
        const Icon(Icons.arrow_forward_ios, color: AppTheme.muted, size: 14), // Trailing arrow
      ]),
    ),
  );
}

