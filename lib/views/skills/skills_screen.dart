// views/skills/skills_screen.dart
// ✅ FIXED: Bottom overflow resolved by adjusting card height ratios

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../core/theme/app_theme.dart';
import '../../models/skill_model.dart';
import '../../viewmodels/skills_viewmodel.dart';

class SkillsScreen extends StatelessWidget {
  const SkillsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final vm = Get.put(SkillsViewModel());

    return Scaffold(
      backgroundColor: AppTheme.bg,
      appBar: AppBar(
        title: const Text('Skills'),
        centerTitle: true,
      ),
      body: Obx(() {
        final skills = vm.skills;

        if (skills.isEmpty) {
          return const Center(
            child: CircularProgressIndicator(color: AppTheme.accent2),
          );
        }

        return GridView.builder(
          padding: const EdgeInsets.all(16),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            mainAxisExtent: 150, // ✅ Fixed pixel height per card — no overflow
          ),
          itemCount: skills.length,
          itemBuilder: (_, i) => _SkillCard(skill: skills[i], index: i),
        );
      }),
    );
  }
}

class _SkillCard extends StatefulWidget {
  final SkillModel skill;
  final int index;

  const _SkillCard({required this.skill, required this.index});

  @override
  State<_SkillCard> createState() => _SkillCardState();
}

class _SkillCardState extends State<_SkillCard>
    with SingleTickerProviderStateMixin {

  late AnimationController _ctrl;
  late Animation<double> _opacity;
  late Animation<double> _barWidth;
  late Animation<Offset> _slide;

  @override
  void initState() {
    super.initState();

    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 700),
    );

    _opacity = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(parent: _ctrl, curve: Curves.easeOut),
    );

    _barWidth = Tween<double>(begin: 0, end: widget.skill.level).animate(
      CurvedAnimation(parent: _ctrl, curve: Curves.easeOut),
    );

    _slide = Tween<Offset>(
      begin: const Offset(0, 0.25),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _ctrl, curve: Curves.easeOut));

    Future.delayed(Duration(milliseconds: widget.index * 100), () {
      if (mounted) _ctrl.forward();
    });
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: _opacity,
      child: SlideTransition(
        position: _slide,
        child: AnimatedBuilder(
          animation: _ctrl,
          builder: (_, __) {
            return Container(
              // ✅ No padding overflow — tight but comfortable
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
              decoration: BoxDecoration(
                color: AppTheme.card,
                border: Border.all(color: AppTheme.border),
                borderRadius: BorderRadius.circular(18),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                mainAxisSize: MainAxisSize.min, // ✅ Don't stretch column
                children: [
                  // Emoji icon
                  Text(
                    widget.skill.emoji,
                    style: const TextStyle(fontSize: 28), // ✅ Slightly smaller
                  ),
                  const SizedBox(height: 6),

                  // Skill name
                  Text(
                    widget.skill.name,
                    style: const TextStyle(
                      color: AppTheme.textMain,
                      fontWeight: FontWeight.w600,
                      fontSize: 12, // ✅ Smaller to fit card
                    ),
                    textAlign: TextAlign.center,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis, // ✅ No text overflow
                  ),
                  const SizedBox(height: 8),

                  // Animated progress bar
                  ClipRRect(
                    borderRadius: BorderRadius.circular(3),
                    child: LinearProgressIndicator(
                      value: _barWidth.value,
                      minHeight: 4,
                      backgroundColor: AppTheme.border,
                      valueColor: const AlwaysStoppedAnimation<Color>(
                        AppTheme.accent2,
                      ),
                    ),
                  ),
                  const SizedBox(height: 5),

                  // Percentage label
                  Text(
                    '${(_barWidth.value * 100).round()}%',
                    style: const TextStyle(
                      color: AppTheme.muted,
                      fontSize: 11,
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}