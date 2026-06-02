import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../config/constants/app_colors.dart';
import '../../config/constants/app_text_styles.dart';
import '../../config/routes/app_pages.dart';
import '../../core/storage/local_storage.dart';

class SplashView extends StatefulWidget {
  const SplashView({super.key});

  @override
  State<SplashView> createState() => _SplashViewState();
}

class _SplashViewState extends State<SplashView> {
  @override
  void initState() {
    super.initState();
    _navigate();
  }

  Future<void> _navigate() async {
    await Future.delayed(const Duration(seconds: 2));
    final storage = Get.find<LocalStorage>();
    if (storage.isLoggedIn) {
      Get.offAllNamed(AppRoutes.productList);
    } else {
      // Replace with login route when you have it
      Get.offAllNamed(AppRoutes.productList);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primary,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.flash_on, size: 80, color: AppColors.white),
            const SizedBox(height: 16),
            Text(
              'Clean App',
              style: AppTextStyles.displayLarge.copyWith(color: AppColors.white),
            ),
            const SizedBox(height: 8),
            Text(
              'GetX + Clean Architecture',
              style: AppTextStyles.bodyMedium.copyWith(
                color: AppColors.white.withOpacity(0.8),
              ),
            ),
            const SizedBox(height: 48),
            const CircularProgressIndicator(
              valueColor: AlwaysStoppedAnimation(AppColors.white),
              strokeWidth: 2,
            ),
          ],
        ),
      ),
    );
  }
}
