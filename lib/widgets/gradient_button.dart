import 'package:flutter/material.dart';
import '../core/theme/app_theme.dart';

class GradientButton extends StatelessWidget {
  final String label;
  final VoidCallback onTap;

  const GradientButton({super.key, required this.label, required this.onTap});

  @override
  Widget build(BuildContext ctx) => GestureDetector(
    onTap: onTap,
    child: Container(
      padding: const EdgeInsets.symmetric(vertical: 14),
      decoration: BoxDecoration(
        gradient: AppTheme.gradientPrimary, // Shared gradient from theme
        borderRadius: BorderRadius.circular(12),
        boxShadow: [BoxShadow(
          color: AppTheme.accent.withOpacity(.35),
          blurRadius: 16, offset: const Offset(0, 4))],
      ),
      child: Center(child: Text(label,
        style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w700))),
    ),
  );
}
