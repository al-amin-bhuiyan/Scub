import 'package:get/get.dart';

/// SplashScreenController manages the splash screen state and navigation logic
/// Following OOP principles with clear separation of concerns
class SplashScreenController extends GetxController {
  // Observable for tracking splash screen visibility
  final RxBool _isVisible = true.obs;
  
  bool get isVisible => _isVisible.value;
  
  @override
  void onInit() {
    super.onInit();
    _initializeSplashScreen();
  }
  
  /// Initialize splash screen and handle navigation timing
  void _initializeSplashScreen() {
    // Additional initialization logic can be added here
    // e.g., loading app configurations, checking authentication, etc.
  }
  
  /// Handle splash screen dismissal
  void dismissSplash() {
    _isVisible.value = false;
  }
}
