import 'package:get/get.dart';

class HomeViewModel extends GetxController {

  /// Currently selected bottom nav tab index (reactive)
  final currentIndex = 0.obs;

  /// Static stats shown on Hero page
  final List<Map<String, dynamic>> stats = [
    {'num': '4+',   'label': 'Projects Built'},
    {'num': '2+',   'label': 'Years Experience'},
    {'num': '100%', 'label': 'Passion'},
  ];

  /// Called when user taps a bottom nav item
  void changeTab(int i) => currentIndex.value = i;
}