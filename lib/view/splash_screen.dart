import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../controller/splash_screen_controller.dart';
import '../utils/app_colors/app_colors.dart';
import '../utils/app_fonts/app_fonts.dart';
import '../utils/custom_assets/custom_assets.dart';
import '../widgets/bottom_sheets/login_bottom_sheet.dart';

/// SplashScreen displays the app logo and branding
/// Following OOP principles with clear separation of UI and business logic
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  // Bottom sheet display delay duration
  static const Duration _bottomSheetDelay = Duration(seconds: 2);

  @override
  void initState() {
    super.initState();
    // Initialize controller
    Get.put(SplashScreenController());
    
    // Schedule bottom sheet display after delay
    _scheduleBottomSheet();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.splashBackground,
      body: SafeArea(
        child: _buildSplashContent(),
      ),
    );
  }

  /// Build the main splash screen content
  Widget _buildSplashContent() {
    return Center(
      child: Padding(
        padding: EdgeInsets.only(top: 80.h),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            _buildAppLogo(),
            SizedBox(height: 20.h),
            _buildAppTitle(),
            SizedBox(height: 4.h),
            _buildAppSubtitle(),
          ],
        ),
      ),
    );
  }

  /// Build the app logo widget
  Widget _buildAppLogo() {
    debugPrint('Loading splash logo from: ${CustomAssets.splashLogo}');
    return Image.asset(
      CustomAssets.splashLogo,
      width: 120.w,
      height: 120.h,
      fit: BoxFit.contain,

    );
  }

  /// Build the app title text
  Widget _buildAppTitle() {
    return Text(
      'SCUBE',
      textAlign: TextAlign.center,
      style: AppFonts.interSemiBold(
        fontSize: 24.sp,
        color: AppColors.splashTextColor,
        letterSpacing: 0.5,
      ),
    );
  }

  /// Build the app subtitle text
  Widget _buildAppSubtitle() {
    return Text(
      'Control & Monitoring System',
      textAlign: TextAlign.center,
      style: AppFonts.interRegular(
        fontSize: 16.sp,
        color: AppColors.splashTextColor,
        letterSpacing: 0.2,
      ),
    );
  }

  /// Schedule bottom sheet display after delay
  void _scheduleBottomSheet() {
    Future.delayed(_bottomSheetDelay, () {
      if (mounted) {
        _showLoginBottomSheet();
      }
    });
  }

  /// Show login bottom sheet
  void _showLoginBottomSheet() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      isDismissible: false,
      enableDrag: false,
      backgroundColor: Colors.transparent,
      builder: (context) => const LoginBottomSheet(),
    );
  }
}