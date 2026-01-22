import 'package:get/get.dart';
import '../controller/splash_screen_controller.dart';
import '../controller/login_controller.dart';
import '../controller/first_page_nav_controller.dart';
import '../controller/second_page_nav_controller.dart';

/// Dependency injection setup for the application
/// Following OOP principles with clean dependency management
class Dependency {
  // Private constructor to prevent instantiation
  Dependency._();

  /// Initialize all dependencies
  static void init() {
    _initControllers();
  }

  /// Initialize all controllers
  static void _initControllers() {
    // Lazy initialization of SplashScreenController
    Get.lazyPut<SplashScreenController>(() => SplashScreenController());
    
    // Lazy initialization of LoginController
    Get.lazyPut<LoginController>(() => LoginController());
    
    // Lazy initialization of FirstPageNavController
    Get.lazyPut<FirstPageNavController>(() => FirstPageNavController());
    
    // Add other controllers here as the app grows
    // Example:
    // Get.lazyPut<AuthController>(() => AuthController());
    // Get.lazyPut<HomeController>(() => HomeController());
  }
}
