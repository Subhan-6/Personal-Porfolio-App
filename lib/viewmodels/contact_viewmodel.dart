// viewmodels/contact_viewmodel.dart
// ✅ FIXED: Removed icon codepoints — icons now live in the view as constants

import 'dart:ui';

import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';
import '../core/constants/app_strings.dart';

class ContactViewModel extends GetxController {

  /// True while resume link is being opened
  final isResumeLoading = false.obs;

  /// Opens any URL in the device's default browser/app
  Future<void> launchLink(String url) async {
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    } else {
      Get.snackbar(
        'Error', 'Could not open link',
        backgroundColor: const Color(0xFF16161F),
        colorText: const Color(0xFFE2E8F0),
      );
    }
  }

  /// Opens resume PDF link with loading state
  Future<void> downloadResume() async {
    isResumeLoading.value = true;
    await launchLink(AppStrings.resumeUrl);
    await Future.delayed(const Duration(milliseconds: 800));
    isResumeLoading.value = false;
  }
}