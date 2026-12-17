import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../app/routes/app_routes.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/services/storage_service.dart';

class OnboardingItem {
  final IconData icon;
  final String title;
  final String description;

  const OnboardingItem({
    required this.icon,
    required this.title,
    required this.description,
  });
}

class OnboardingController extends GetxController {
  final pageController = PageController();
  final currentPage = 0.obs;

  final List<OnboardingItem> items = const [
    OnboardingItem(
      icon: Icons.engineering,
      title: 'Smart Field Operations',
      description:
          'Access your daily job assignments, customer locations, and work orders in real-time from anywhere in the field.',
    ),
    OnboardingItem(
      icon: Icons.alt_route,
      title: 'Optimized Route Navigation',
      description:
          'Save travel time with sequenced stops across Ahmedabad and Gandhinagar with integrated map routing.',
    ),
    OnboardingItem(
      icon: Icons.assignment_turned_in,
      title: 'Digital Signatures & Worksheets',
      description:
          'Complete job checklists, attach site photos, and collect customer verification signatures on the spot.',
    ),
  ];

  @override
  void onClose() {
    pageController.dispose();
    super.onClose();
  }

  void onPageChanged(int index) {
    currentPage.value = index;
  }

  void nextPage() {
    if (currentPage.value < items.length - 1) {
      pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    } else {
      finishOnboarding();
    }
  }

  void skip() {
    finishOnboarding();
  }

  Future<void> finishOnboarding() async {
    final storage = Get.find<StorageService>();
    await storage.write(AppConstants.storageKeyOnboardingDone, true);
    Get.offAllNamed(AppRoutes.login);
  }
}
