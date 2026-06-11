import 'package:flutter/material.dart';
import '../core/theme/app_theme.dart';
import '../models/skill_model.dart';

class AnimatedSkillCard extends StatefulWidget {
  final SkillModel skill;
  final int index; // Stagger delay = index × 100ms

  const AnimatedSkillCard({super.key, required this.skill, required this.index});
  @override State<AnimatedSkillCard> createState() => _AnimatedSkillCardState();
}

class _AnimatedSkillCardState extends State<AnimatedSkillCard>
    with SingleTickerProviderStateMixin {

  late AnimationController _ctrl;
  late Animation<double> _opacity;  // Card fade-in
  late Animation<double> _barWidth; // Progress bar fill (0 → skill.level)
  late Animation<Offset> _slide;    // Card slide-up

  @override
  void initState() {
    super.initState();
    _ctrl     = AnimationController(vsync: this, duration: const Duration(milliseconds: 700));
    _opacity  = Tween<double>(begin: 0, end: 1).animate(CurvedAnimation(parent: _ctrl, curve: Curves.easeOut));
    // Progress bar animates from 0 to the actual skill level
    _barWidth = Tween<double>(begin: 0, end: widget.skill.level).animate(CurvedAnimation(parent: _ctrl, curve: Curves.easeOut));
    _slide    = Tween<Offset>(begin: const Offset(0, .25), end: Offset.zero).animate(CurvedAnimation(parent: _ctrl, curve: Curves.easeOut));

    // Staggered entry: each card enters 100ms after the previous
    Future.delayed(Duration(milliseconds: widget.index * 100), () {
      if (mounted) _ctrl.forward();
    });
  }

  @override void dispose() { _ctrl.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext ctx) => FadeTransition(
    opacity: _opacity,
    child: SlideTransition(position: _slide,
      child: AnimatedBuilder(
        animation: _ctrl, // Rebuilds on every animation frame for smooth bar fill
        builder: (_, __) => Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: AppTheme.card,
            border: Border.all(color: AppTheme.border),
            borderRadius: BorderRadius.circular(18)),
          child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
            // Skill emoji icon
            Text(widget.skill.emoji, style: const TextStyle(fontSize: 32)),
            const SizedBox(height: 10),
            // Skill name
            Text(widget.skill.name,
              style: const TextStyle(color: AppTheme.textMain, fontWeight: FontWeight.w600, fontSize: 14)),
            const SizedBox(height: 12),
            // Animated progress bar — fills up as card enters
            ClipRRect(
              borderRadius: BorderRadius.circular(3),
              child: LinearProgressIndicator(
                value: _barWidth.value, // Animates from 0 → skill.level
                minHeight: 4,
                backgroundColor: AppTheme.border,
                valueColor: const AlwaysStoppedAnimation(AppTheme.accent2))),
            const SizedBox(height: 6),
            // Percentage label (updates live during animation)
            Text('${(_barWidth.value * 100).round()}%',
              style: const TextStyle(color: AppTheme.muted, fontSize: 11)),
          ]),
        ))),
  );
}