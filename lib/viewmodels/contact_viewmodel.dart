import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';
import '../core/constants/app_strings.dart';
import '../core/theme/app_theme.dart';

class ContactViewModel extends GetxController {

  /// True while resume link is being opened — drives button loading state
  final isResumeLoading = false.obs;

  /// Contact link data shown in ContactScreen & Hero page
  /// icon codepoints map to MaterialIcons
  final List<Map<String, dynamic>> contactLinks = [
    {'icon': 0xe22a, 'label': AppStrings.email,   'url': 'mailto:${AppStrings.email}'},
    {'icon': 0xe943, 'label': 'GitHub Profile',   'url': AppStrings.github},
    {'icon': 0xe7ef, 'label': 'LinkedIn Profile', 'url': AppStrings.linkedin},
    {'icon': 0xe0b7, 'label': 'WhatsApp',         'url': AppStrings.whatsapp},
  ];

  /// Opens any URL in the device's default browser/app
  /// Shows a GetX snackbar if the URL cannot be launched
  Future<void> launchLink(String url) async {
    final uri = Uri.parse(url);

    // Use externalApplication for web URLs, but platformDefault for schemes like mailto:
    final mode = (uri.scheme == 'http' || uri.scheme == 'https')
        ? LaunchMode.externalApplication
        : LaunchMode.platformDefault;

    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: mode);
    } else {
      // Notify the user if the link fails to open
      Get.snackbar(
        'Error', 'Could not open link',
        backgroundColor: AppTheme.card,
        colorText: AppTheme.textMain,
      );
    }
  }

  /// Downloads resume — sets loading flag while opening the link
  Future<void> downloadResume() async {
    isResumeLoading.value = true;
    await launchLink(AppStrings.resumeUrl); // Open resume PDF
    await Future.delayed(const Duration(milliseconds: 800));
    isResumeLoading.value = false; // Reset loading state
  }
}