import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../core/theme/app_theme.dart';
import '../../core/constants/app_strings.dart';
import '../../viewmodels/splash_viewmodel.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});
  @override State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {

  // Register SplashViewModel — GetX manages its lifecycle
  final vm = Get.put(SplashViewModel());

  // ── Animation controllers ────────────────────────────────
  late AnimationController _logoCtrl; // Logo scale + rotate
  late AnimationController _ringCtrl; // Pulsing rings (looping)
  late AnimationController _textCtrl; // Name + tagline slide-in

  // ── Logo animations ──────────────────────────────────────
  late Animation<double> _logoScale;   // Elastic bounce-in
  late Animation<double> _logoOpacity; // Fade-in
  late Animation<double> _logoRotate;  // Slight rotation on entry

  // ── Ring pulse animations ────────────────────────────────
  late Animation<double> _ring1;       // Inner ring scale
  late Animation<double> _ring2;       // Outer ring scale
  late Animation<double> _ringOpacity; // Rings fade as they expand

  // ── Text animations ──────────────────────────────────────
  late Animation<double> _nameOpacity; // Name fade-in
  late Animation<double> _tagOpacity;  // Tagline fade-in
  late Animation<Offset> _nameSlide;   // Name slide-up
  late Animation<Offset> _tagSlide;    // Tagline slide-up

  @override
  void initState() {
    super.initState();

    // Logo controller — 900ms, runs once
    _logoCtrl    = AnimationController(vsync: this, duration: const Duration(milliseconds: 900));
    _logoScale   = Tween<double>(begin: 0, end: 1).animate(CurvedAnimation(parent: _logoCtrl, curve: Curves.elasticOut));
    _logoOpacity = Tween<double>(begin: 0, end: 1).animate(CurvedAnimation(parent: _logoCtrl, curve: const Interval(0, .5)));
    _logoRotate  = Tween<double>(begin: -.3, end: 0).animate(CurvedAnimation(parent: _logoCtrl, curve: Curves.easeOut));

    // Ring controller — 1800ms, repeats forever
    _ringCtrl    = AnimationController(vsync: this, duration: const Duration(milliseconds: 1800))..repeat();
    _ring1       = Tween<double>(begin: 1, end: 2.2).animate(CurvedAnimation(parent: _ringCtrl, curve: Curves.easeOut));
    _ring2       = Tween<double>(begin: 1, end: 2.8).animate(CurvedAnimation(parent: _ringCtrl, curve: const Interval(.2, 1, curve: Curves.easeOut)));
    _ringOpacity = Tween<double>(begin: .5, end: 0).animate(CurvedAnimation(parent: _ringCtrl, curve: Curves.easeOut));

    // Text controller — 700ms, runs once after logo starts
    _textCtrl    = AnimationController(vsync: this, duration: const Duration(milliseconds: 700));
    _nameOpacity = Tween<double>(begin: 0, end: 1).animate(CurvedAnimation(parent: _textCtrl, curve: const Interval(0, .6, curve: Curves.easeOut)));
    _nameSlide   = Tween<Offset>(begin: const Offset(0, .4), end: Offset.zero).animate(CurvedAnimation(parent: _textCtrl, curve: const Interval(0, .6, curve: Curves.easeOut)));
    _tagOpacity  = Tween<double>(begin: 0, end: 1).animate(CurvedAnimation(parent: _textCtrl, curve: const Interval(.3, 1, curve: Curves.easeOut)));
    _tagSlide    = Tween<Offset>(begin: const Offset(0, .4), end: Offset.zero).animate(CurvedAnimation(parent: _textCtrl, curve: const Interval(.3, 1, curve: Curves.easeOut)));

    // Staggered start: logo first, text 500ms later
    Future.delayed(const Duration(milliseconds: 200), () => _logoCtrl.forward());
    Future.delayed(const Duration(milliseconds: 700),  () => _textCtrl.forward());
  }

  @override
  void dispose() {
    // Always dispose controllers to avoid memory leaks
    _logoCtrl.dispose();
    _ringCtrl.dispose();
    _textCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext ctx) =>
    // Obx watches vm.opacity — triggers AnimatedOpacity on fade-out
    Obx(() => AnimatedOpacity(
      duration: const Duration(milliseconds: 500),
      opacity: vm.opacity.value,
      child: Scaffold(
        backgroundColor: AppTheme.bg,
        body: Container(
          // Radial background glow
          decoration: const BoxDecoration(
            gradient: RadialGradient(
              center: Alignment(0, -.3), radius: 1.0,
              colors: [Color(0x337C3AED), AppTheme.bg],
            ),
          ),
          child: SafeArea(child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Spacer(flex: 2),

              // ── Animated logo with pulse rings ──────────
              AnimatedBuilder(
                animation: Listenable.merge([_logoCtrl, _ringCtrl]),
                builder: (_, __) => SizedBox(
                  width: 180, height: 180,
                  child: Stack(alignment: Alignment.center, children: [

                    // Inner ring — expands and fades
                    Opacity(
                      opacity: _ringOpacity.value * _logoOpacity.value,
                      child: Transform.scale(scale: _ring1.value,
                        child: Container(width: 100, height: 100,
                          decoration: BoxDecoration(shape: BoxShape.circle,
                            border: Border.all(color: AppTheme.accent, width: 1.5))))),

                    // Outer ring — larger, slight delay
                    Opacity(
                      opacity: _ringOpacity.value * .6 * _logoOpacity.value,
                      child: Transform.scale(scale: _ring2.value,
                        child: Container(width: 100, height: 100,
                          decoration: BoxDecoration(shape: BoxShape.circle,
                            border: Border.all(color: AppTheme.accent3, width: 1))))),

                    // MSQ logo box — bounces in with rotation
                    Transform.rotate(angle: _logoRotate.value,
                      child: Transform.scale(scale: _logoScale.value,
                        child: Opacity(opacity: _logoOpacity.value,
                          child: Container(
                            width: 110, height: 110,
                            decoration: BoxDecoration(
                              gradient: AppTheme.gradientPrimary,
                              borderRadius: BorderRadius.circular(28),
                              boxShadow: [BoxShadow(
                                color: AppTheme.accent.withOpacity(.5),
                                blurRadius: 32, spreadRadius: 4)]),
                            child: const Center(child: Text('MSQ',
                              style: TextStyle(
                                color: Colors.white, fontSize: 26,
                                fontWeight: FontWeight.w800, letterSpacing: 1))))))),
                  ])),
              ),

              const SizedBox(height: 48),

              // ── Name slide-up animation ──────────────────
              FadeTransition(opacity: _nameOpacity,
                child: SlideTransition(position: _nameSlide,
                  child: ShaderMask(
                    shaderCallback: (b) => AppTheme.gradientText.createShader(b),
                    child: const Text(AppStrings.name,
                      style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800, color: Colors.white),
                      textAlign: TextAlign.center)))),

              const SizedBox(height: 10),

              // ── Tagline slide-up animation ───────────────
              FadeTransition(opacity: _tagOpacity,
                child: SlideTransition(position: _tagSlide,
                  child: const Text('Flutter Developer  💙',
                    style: TextStyle(color: AppTheme.muted, fontSize: 14, letterSpacing: .5)))),

              const Spacer(flex: 2),

              // ── Progress bar (driven by ViewModel) ───────
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 48),
                child: Obx(() => Column(children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(4),
                    child: LinearProgressIndicator(
                      value: vm.progress.value,    // Reactive — updates automatically
                      minHeight: 3,
                      backgroundColor: AppTheme.border,
                      valueColor: const AlwaysStoppedAnimation(AppTheme.accent2))),
                  const SizedBox(height: 12),
                  Text(vm.loadingText.value,       // Reactive — cycling loading labels
                    style: const TextStyle(color: AppTheme.muted, fontSize: 11, letterSpacing: .5)),
                ]))),

              const SizedBox(height: 40),
            ],
          )),
        ),
      ),
    ));
}
