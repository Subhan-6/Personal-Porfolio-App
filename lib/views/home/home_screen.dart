import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../core/theme/app_theme.dart';
import '../../core/constants/app_strings.dart';
import '../../viewmodels/home_viewmodel.dart';
import '../../viewmodels/contact_viewmodel.dart';
import '../projects/projects_screen.dart';
import '../skills/skills_screen.dart';
import '../contact/contact_screen.dart';
import '../../widgets/resume_button.dart';
import '../../widgets/gradient_button.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen>
    with SingleTickerProviderStateMixin {

  // Register HomeViewModel — persists for the app's lifetime
  final vm = Get.put(HomeViewModel());

  // Pre-register ContactViewModel here so resume button works on hero page too
  final _ = Get.put(ContactViewModel());

  // Page transition animation
  late AnimationController _pageCtrl;
  late Animation<double> _pageFade;
  late Animation<Offset> _pageSlide;

  // Ordered list of tab pages — index matches bottom nav
  final _pages = const [
    _HeroPage(),       // index 0 — Home
    ProjectsScreen(),  // index 1 — Projects
    SkillsScreen(),    // index 2 — Skills
    ContactScreen(),   // index 3 — Contact
  ];

  @override
  void initState() {
    super.initState();
    // Subtle slide+fade when switching tabs
    _pageCtrl  = AnimationController(vsync: this, duration: const Duration(milliseconds: 500));
    _pageFade  = CurvedAnimation(parent: _pageCtrl, curve: Curves.easeOut);
    _pageSlide = Tween<Offset>(begin: const Offset(0, .08), end: Offset.zero)
        .animate(CurvedAnimation(parent: _pageCtrl, curve: Curves.easeOut));
    _pageCtrl.forward(); // Animate in on first load
  }

  @override void dispose() { _pageCtrl.dispose(); super.dispose(); }

  /// Handles tab switch: updates ViewModel + restarts page transition
  void _onTabChange(int i) {
    vm.changeTab(i);
    _pageCtrl.reset();
    _pageCtrl.forward();
  }

  @override
  Widget build(BuildContext ctx) =>
    // Obx watches currentIndex — rebuilds when tab changes
    Obx(() => Scaffold(
      body: FadeTransition(
        opacity: _pageFade,
        child: SlideTransition(
          position: _pageSlide,
          child: _pages[vm.currentIndex.value], // Show active tab
        ),
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: vm.currentIndex.value,
        onDestinationSelected: _onTabChange, // Delegate to ViewModel
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home_outlined), selectedIcon: Icon(Icons.home),  label: 'Home'),
          NavigationDestination(icon: Icon(Icons.work_outline),  selectedIcon: Icon(Icons.work),   label: 'Projects'),
          NavigationDestination(icon: Icon(Icons.code_outlined), selectedIcon: Icon(Icons.code),   label: 'Skills'),
          NavigationDestination(icon: Icon(Icons.mail_outline),  selectedIcon: Icon(Icons.mail),   label: 'Contact'),
        ],
      ),
    ));
}

// ── Hero page ─────────────────────────────────────────────────
// Sub-view within HomeScreen — displays personal intro, stats & CTAs
// Reads data from HomeViewModel (stats) and ContactViewModel (resume)
class _HeroPage extends StatelessWidget {
  const _HeroPage();

  @override
  Widget build(BuildContext ctx) {
    // Get already-registered ViewModels (no re-creation)
    final vm  = Get.find<HomeViewModel>();
    final cvm = Get.find<ContactViewModel>();

    return SingleChildScrollView(
      child: Container(
        // Subtle radial purple glow on hero background
        decoration: const BoxDecoration(
          gradient: RadialGradient(
            center: Alignment(0, -.5), radius: 1.2,
            colors: [Color(0x2A7C3AED), AppTheme.bg],
          ),
        ),
        child: SafeArea(child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            const SizedBox(height: 32),

            // ── Availability badge ───────────────────────
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
              decoration: BoxDecoration(
                color: AppTheme.accent.withOpacity(.12),
                border: Border.all(color: AppTheme.accent2.withOpacity(.3)),
                borderRadius: BorderRadius.circular(50),
              ),
              child: const Text(AppStrings.badge,
                style: TextStyle(color: AppTheme.accent2, fontSize: 12, fontWeight: FontWeight.w600)),
            ),

            const SizedBox(height: 28),

            // ── Avatar box ───────────────────────────────
            Container(
              width: 90, height: 90,
              decoration: BoxDecoration(
                gradient: AppTheme.gradientPrimary,
                borderRadius: BorderRadius.circular(22),
                boxShadow: [BoxShadow(
                  color: AppTheme.accent.withOpacity(.4),
                  blurRadius: 24, offset: const Offset(0, 8))],
              ),
              child: const Center(child: Text('👨‍💻', style: TextStyle(fontSize: 40))),
            ),

            const SizedBox(height: 24),

            // ── Gradient name text ───────────────────────
            ShaderMask(
              shaderCallback: (b) => AppTheme.gradientText.createShader(b),
              child: const Text(AppStrings.name,
                style: TextStyle(
                  fontSize: 32, fontWeight: FontWeight.w800,
                  color: Colors.white, height: 1.2))),

            const SizedBox(height: 12),

            // ── Tagline ──────────────────────────────────
            const Text(AppStrings.tagline,
              style: TextStyle(color: AppTheme.muted, fontSize: 13, height: 1.7)),

            const SizedBox(height: 32),

            // ── Stats row (from HomeViewModel) ───────────
            Row(
              children: vm.stats.map((s) => Padding(
                padding: const EdgeInsets.only(right: 32),
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  ShaderMask(
                    shaderCallback: (b) => AppTheme.gradientText.createShader(b),
                    child: Text(s['num']!,
                      style: const TextStyle(
                        fontSize: 22, fontWeight: FontWeight.w800, color: Colors.white))),
                  Text(s['label']!,
                    style: const TextStyle(color: AppTheme.muted, fontSize: 11)),
                ]),
              )).toList(),
            ),

            const SizedBox(height: 32),

            // ── CTA buttons row ──────────────────────────
            Row(children: [
              Expanded(child: GradientButton(
                label: 'View Projects',
                onTap: () => vm.changeTab(1), // Navigate to Projects tab
              )),
              const SizedBox(width: 12),
              Expanded(child: OutlinedButton(
                onPressed: () => vm.changeTab(3), // Navigate to Contact tab
                style: OutlinedButton.styleFrom(
                  side: const BorderSide(color: AppTheme.accent2),
                  foregroundColor: AppTheme.accent2,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                child: const Text('Contact Me', style: TextStyle(fontWeight: FontWeight.w600)),
              )),
            ]),

            const SizedBox(height: 14),

            // ── Resume button (uses ContactViewModel) ────
            ResumeButton(
              onTap: cvm.downloadResume,       // Calls ViewModel method
              isLoading: cvm.isResumeLoading,  // Reactive loading state
            ),

            const SizedBox(height: 40),
          ]),
        )),
      ),
    );
  }
}