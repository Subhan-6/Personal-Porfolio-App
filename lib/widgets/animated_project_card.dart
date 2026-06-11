import 'package:flutter/material.dart';
import '../core/theme/app_theme.dart';
import '../models/project_model.dart';

class AnimatedProjectCard extends StatefulWidget {
  final ProjectModel project;
  final int index; // Stagger delay = index × 150ms

  const AnimatedProjectCard({super.key, required this.project, required this.index});
  @override State<AnimatedProjectCard> createState() => _AnimatedProjectCardState();
}

class _AnimatedProjectCardState extends State<AnimatedProjectCard>
    with SingleTickerProviderStateMixin {

  late AnimationController _ctrl;
  late Animation<double> _opacity; // Fade in
  late Animation<Offset> _slide;   // Slide up
  bool _pressed = false;           // Tracks tap-down for press feedback

  @override
  void initState() {
    super.initState();
    _ctrl    = AnimationController(vsync: this, duration: const Duration(milliseconds: 500));
    _opacity = Tween<double>(begin: 0, end: 1).animate(CurvedAnimation(parent: _ctrl, curve: Curves.easeOut));
    _slide   = Tween<Offset>(begin: const Offset(0, .3), end: Offset.zero).animate(CurvedAnimation(parent: _ctrl, curve: Curves.easeOut));

    // Staggered entry: each card enters 150ms after the previous
    Future.delayed(Duration(milliseconds: widget.index * 150), () {
      if (mounted) _ctrl.forward();
    });
  }

  @override void dispose() { _ctrl.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext ctx) => FadeTransition(
    opacity: _opacity,
    child: SlideTransition(position: _slide,
      child: GestureDetector(
        // Subtle press-down effect on tap
        onTapDown:   (_) => setState(() => _pressed = true),
        onTapUp:     (_) => setState(() => _pressed = false),
        onTapCancel: ()  => setState(() => _pressed = false),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          // Slight downward shift when pressed
          transform: Matrix4.translationValues(0, _pressed ? 2 : 0, 0),
          decoration: BoxDecoration(
            color: AppTheme.card,
            // Border highlights on press
            border: Border.all(color: _pressed ? AppTheme.accent2 : AppTheme.border),
            borderRadius: BorderRadius.circular(20),
            boxShadow: _pressed
              ? [BoxShadow(color: AppTheme.accent.withOpacity(.25), blurRadius: 24, offset: const Offset(0, 8))]
              : [],
          ),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [

            // ── Gradient thumbnail with emoji ────────────
            Container(
              height: 140,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [widget.project.gradientStart, widget.project.gradientEnd],
                  begin: Alignment.topLeft, end: Alignment.bottomRight),
                borderRadius: const BorderRadius.vertical(top: Radius.circular(20))),
              child: Center(child: Text(widget.project.emoji,
                style: const TextStyle(fontSize: 56)))),

            // ── Card body ────────────────────────────────
            Padding(
              padding: const EdgeInsets.all(18),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [

                // Category tag badge
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: AppTheme.accent.withOpacity(.12),
                    border: Border.all(color: AppTheme.accent2.withOpacity(.25)),
                    borderRadius: BorderRadius.circular(50)),
                  child: Text(widget.project.tag,
                    style: const TextStyle(color: AppTheme.accent2, fontSize: 11, fontWeight: FontWeight.w600))),

                const SizedBox(height: 10),

                // Project title
                Text(widget.project.title,
                  style: const TextStyle(color: AppTheme.textMain, fontSize: 18, fontWeight: FontWeight.w700)),

                const SizedBox(height: 8),

                // Description
                Text(widget.project.description,
                  style: const TextStyle(color: AppTheme.muted, fontSize: 13, height: 1.6)),

                const SizedBox(height: 14),

                // Tech stack chips
                Wrap(
                  spacing: 8, runSpacing: 8,
                  children: widget.project.techs.map((t) => Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: AppTheme.accent3.withOpacity(.1),
                      border: Border.all(color: AppTheme.accent3.withOpacity(.2)),
                      borderRadius: BorderRadius.circular(6)),
                    child: Text(t, style: const TextStyle(color: AppTheme.accent3, fontSize: 11)),
                  )).toList()),
              ])),
          ]),
        ),
      ),
    ),
  );
}