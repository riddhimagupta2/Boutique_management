import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ShellController extends GetxController {
  final currentIndex = 0.obs;

  late final PageController pageController;

  @override
  void onInit() {
    pageController = PageController();
    super.onInit();
  }

  void changePage(int index) {
    if (currentIndex.value == index) return;

    currentIndex.value = index;

    pageController.animateToPage(
      index,
      duration: const Duration(milliseconds: 280),
      curve: Curves.easeInOut,
    );
  }

  @override
  void onClose() {
    pageController.dispose();
    super.onClose();
  }
}