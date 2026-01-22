import 'package:flutter/material.dart';
import 'package:get/get.dart';

/// LoginController manages login form state and authentication logic
/// Following OOP principles with clear separation of concerns
class LoginController extends GetxController {
  // Form controllers
  final TextEditingController usernameController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  
  // Observable states
  final RxBool _isPasswordVisible = false.obs;
  final RxBool _isLoading = false.obs;
  
  // Getters
  bool get isPasswordVisible => _isPasswordVisible.value;
  bool get isLoading => _isLoading.value;
  
  /// Toggle password visibility
  void togglePasswordVisibility() {
    _isPasswordVisible.value = !_isPasswordVisible.value;
  }
  
  /// Validate login form
  bool _validateForm() {
    if (usernameController.text.trim().isEmpty) {
      _showErrorMessage('Please enter username');
      return false;
    }
    
    if (passwordController.text.trim().isEmpty) {
      _showErrorMessage('Please enter password');
      return false;
    }
    
    return true;
  }
  
  /// Handle login action
  Future<void> login({VoidCallback? onSuccess}) async {
    if (!_validateForm()) return;
    
    try {
      _isLoading.value = true;
      
      // TODO: Implement actual login API call
      await Future.delayed(const Duration(seconds: 2)); // Simulating API call
      
      _showSuccessMessage('Login successful');
      
      // Close the bottom sheet and navigate
      if (onSuccess != null) {
        onSuccess();
      }
      
    } catch (error) {
      _showErrorMessage('Login failed: $error');
    } finally {
      _isLoading.value = false;
    }
  }
  
  /// Navigate to forgot password screen
  void navigateToForgotPassword() {
    // TODO: Implement navigation to forgot password screen
    // Get.toNamed(AppPath.forgotPassword);
    _showInfoMessage('Forgot password feature coming soon');
  }
  
  /// Navigate to register screen
  void navigateToRegister() {
    // TODO: Implement navigation to register screen
    // Get.toNamed(AppPath.register);
    _showInfoMessage('Register feature coming soon');
  }
  
  /// Show error message
  void _showErrorMessage(String message) {
    Get.snackbar(
      'Error',
      message,
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: Colors.red.shade400,
      colorText: Colors.white,
      margin: const EdgeInsets.all(16),
      borderRadius: 8,
      duration: const Duration(seconds: 2),
    );
  }
  
  /// Show success message
  void _showSuccessMessage(String message) {
    Get.snackbar(
      'Success',
      message,
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: Colors.green.shade400,
      colorText: Colors.white,
      margin: const EdgeInsets.all(16),
      borderRadius: 8,
      duration: const Duration(seconds: 2),
    );
  }
  
  /// Show info message
  void _showInfoMessage(String message) {
    Get.snackbar(
      'Info',
      message,
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: Colors.blue.shade400,
      colorText: Colors.white,
      margin: const EdgeInsets.all(16),
      borderRadius: 8,
      duration: const Duration(seconds: 2),
    );
  }
  
  @override
  void onClose() {
    // Dispose controllers to prevent memory leaks
    usernameController.dispose();
    passwordController.dispose();
    super.onClose();
  }
}
