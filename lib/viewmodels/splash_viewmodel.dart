
import 'package:get/get.dart';
import '../views/home/home_screen.dart';

class SplashViewModel extends GetxController {

  // ── Reactive state (Obx watches these) ──────────────────
  final progress    = 0.0.obs;              // Progress bar value (0.0 → 1.0)
  final loadingText = 'Initializing...'.obs; // Dynamic loading label
  final opacity     = 1.0.obs;              // Controls fade-out before navigation

  @override
  void onInit() {
    super.onInit();
    _startSequence(); // Auto-start on controller init
  }

  /// Master sequence: run progress → fade out → navigate
  Future<void> _startSequence() async {
    await Future.delayed(const Duration(milliseconds: 400)); // Small startup delay
    await _runProgress();
    await Future.delayed(const Duration(milliseconds: 300));
    opacity.value = 0.0; // Trigger fade-out animation in view
    await Future.delayed(const Duration(milliseconds: 500));
    // Navigate to HomeScreen and remove SplashScreen from stack
    Get.off(() => const HomeScreen(), transition: Transition.fade);
  }

  /// Increments progress value step-by-step and updates loading text
  Future<void> _runProgress() async {
    const steps = 40; // Number of progress increments
    for (int i = 0; i <= steps; i++) {
      await Future.delayed(const Duration(milliseconds: 60));
      progress.value    = i / steps;         // Update progress bar
      loadingText.value = _label(progress.value); // Update label
    }
  }

  /// Returns a contextual loading message based on current progress
  String _label(double v) {
    if (v < .3) return 'Initializing...';
    if (v < .6) return 'Loading projects...';
    if (v < .9) return 'Almost ready...';
    return 'Welcome! 🚀';
  }
}
