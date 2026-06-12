// views/contact/contact_screen.dart
// ✅ FIXED: Replaced dynamic IconData(codepoint) with constant Icons.*
// Release builds cannot use non-constant IconData instances

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../core/theme/app_theme.dart';
import '../../viewmodels/contact_viewmodel.dart';
import '../../widgets/resume_button.dart';

class ContactScreen extends StatelessWidget {
  const ContactScreen({super.key});

  @override
  Widget build(BuildContext context) {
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

              // Heading
              ShaderMask(
                shaderCallback: (b) => AppTheme.gradientText.createShader(b),
                child: const Text("Let's Work Together 🚀",
                  style: TextStyle(
                    fontSize: 22, fontWeight: FontWeight.w800, color: Colors.white),
                  textAlign: TextAlign.center)),

              const SizedBox(height: 14),

              const Text(
                "I'm open to freelance projects, full-time roles & exciting collabs. Let's build something great!",
                style: TextStyle(color: AppTheme.muted, fontSize: 13, height: 1.7),
                textAlign: TextAlign.center),

              const SizedBox(height: 28),

              // ✅ FIXED: Use constant Icons.* instead of IconData(codepoint)
              _ContactTile(
                icon: Icons.email_outlined,
                label: 'subhanqamar@gmail.com',
                onTap: () => vm.launchLink('mailto:subhanqamar@gmail.com'),
              ),
              const SizedBox(height: 12),
              _ContactTile(
                icon: Icons.code,
                label: 'GitHub Profile',
                onTap: () => vm.launchLink('https://github.com/Subhan-6'),
              ),
              const SizedBox(height: 12),
              _ContactTile(
                icon: Icons.work_outline,
                label: 'LinkedIn Profile',
                onTap: () => vm.launchLink('https://linkedin.com/in/subhanqamar'),
              ),
              const SizedBox(height: 12),
              _ContactTile(
                icon: Icons.chat_outlined,
                label: 'WhatsApp',
                onTap: () => vm.launchLink('https://wa.me/92XXXXXXXXXX'),
              ),

              const SizedBox(height: 16),

              // Resume button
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

// Reusable contact tile
class _ContactTile extends StatelessWidget {
  final IconData icon;   // ✅ Now always a constant Icon
  final String label;
  final VoidCallback onTap;

  const _ContactTile({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) => GestureDetector(
    onTap: onTap,
    child: Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        color: AppTheme.bg,
        border: Border.all(color: AppTheme.border),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(children: [
        Icon(icon, color: AppTheme.accent2, size: 20),
        const SizedBox(width: 12),
        Expanded(
          child: Text(label,
            style: const TextStyle(
              color: AppTheme.textMain, fontSize: 13, fontWeight: FontWeight.w500),
            overflow: TextOverflow.ellipsis,
          ),
        ),
        const Icon(Icons.arrow_forward_ios, color: AppTheme.muted, size: 14),
      ]),
    ),
  );
}