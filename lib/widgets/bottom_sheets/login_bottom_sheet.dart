import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import '../../controller/login_controller.dart';
import '../../utils/app_colors/app_colors.dart';
import '../../utils/app_fonts/app_fonts.dart';
import '../../routes/app_path.dart';

/// LoginBottomSheet - A reusable bottom sheet component for user login
/// Following OOP principles with clear separation of concerns
class LoginBottomSheet extends StatelessWidget {
  const LoginBottomSheet({super.key});

  @override
  Widget build(BuildContext context) {
    final LoginController controller = Get.put(LoginController());
    final screenHeight = MediaQuery.of(context).size.height;

    return Container(
      constraints: BoxConstraints(
        maxHeight: screenHeight * 0.8,
      ),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(25.r),
          topRight: Radius.circular(25.r),
        ),
      ),

        child: Padding(
          padding: EdgeInsets.only(
            left: 24.w,
            right: 24.w,
            top: 32.h,
            bottom: MediaQuery.of(context).viewInsets.bottom + 32.h,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              _buildTitle(),
              SizedBox(height: 32.h),
              _buildUsernameField(controller),
              SizedBox(height: 16.h),
              _buildPasswordField(controller),
              SizedBox(height: 8.h),
              _buildForgotPasswordButton(controller),
              SizedBox(height: 16.h),
              _buildLoginButton(controller),
              SizedBox(height: 16.h),
              _buildRegisterPrompt(controller),
            ],
          ),
        ),
      );

  }

  /// Build the title widget
  Widget _buildTitle() {
    return Text(
      'Login',
      style: AppFonts.interBold(
        fontSize: 24.sp,
        color: AppColors.black,
      ),
    );
  }

  /// Build username input field
  Widget _buildUsernameField(LoginController controller) {
    return TextField(
      controller: controller.usernameController,
      decoration: InputDecoration(
        hintText: 'Username',
        hintStyle: AppFonts.interRegular(
          fontSize: 14.sp,
          color: Colors.grey[500]!,
        ),
        filled: true,
        fillColor: Colors.grey[100],
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12.r),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12.r),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12.r),
          borderSide: BorderSide(color: AppColors.primaryBlue, width: 1.5),
        ),
        contentPadding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
      ),
      style: AppFonts.interRegular(
        fontSize: 14.sp,
        color: AppColors.black,
      ),
    );
  }

  /// Build password input field with visibility toggle
  Widget _buildPasswordField(LoginController controller) {
    return Obx(() => TextField(
          controller: controller.passwordController,
          obscureText: !controller.isPasswordVisible,
          decoration: InputDecoration(
            hintText: 'Password',
            hintStyle: AppFonts.interRegular(
              fontSize: 14.sp,
              color: Colors.grey[500]!,
            ),
            filled: true,
            fillColor: Colors.grey[100],
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12.r),
              borderSide: BorderSide.none,
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12.r),
              borderSide: BorderSide.none,
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12.r),
              borderSide: BorderSide(color: AppColors.primaryBlue, width: 1.5),
            ),
            contentPadding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
            suffixIcon: IconButton(
              icon: Icon(
                controller.isPasswordVisible
                    ? Icons.visibility_outlined
                    : Icons.visibility_off_outlined,
                color: Colors.grey[600],
              ),
              onPressed: controller.togglePasswordVisibility,
            ),
          ),
          style: AppFonts.interRegular(
            fontSize: 14.sp,
            color: AppColors.black,
          ),
        ));
  }

  /// Build forgot password button
  Widget _buildForgotPasswordButton(LoginController controller) {
    return Align(
      alignment: Alignment.centerRight,
      child: TextButton(
        onPressed: controller.navigateToForgotPassword,
        style: TextButton.styleFrom(
          padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 4.h),
          minimumSize: Size.zero,
          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
        ),
        child: Text(
          'Forget password?',
          style: AppFonts.interRegular(
            fontSize: 13.sp,
            color: Colors.grey[600]!,
            decoration: TextDecoration.underline, // Add this line to underline the text
          ),
        ),
      ),
    );
  }

  /// Build login button with gradient background
  Widget _buildLoginButton(LoginController controller) {
    return Container(
      width: double.infinity,
      height: 56.h,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12.r),
        gradient: const LinearGradient(
          colors: [Color(0xFF0099FF), Color(0xFF0077CC)],
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
        ),
      ),
      child: Builder(
        builder: (context) {
          return ElevatedButton(
            onPressed: () {
              if (!controller.isLoading) {
                controller.login(
                  onSuccess: () {
                    // Close bottom sheet
                    Navigator.pop(context);
                    // Navigate to first page nav
                    context.go(AppPath.firstPageNav);
                  },
                );
              }
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.transparent,
              shadowColor: Colors.transparent,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12.r),
              ),
            ),
            child: Obx(() => controller.isLoading
                ? SizedBox(
                    width: 24.w,
                    height: 24.h,
                    child: const CircularProgressIndicator(
                      color: Colors.white,
                      strokeWidth: 2.5,
                    ),
                  )
                : Text(
                    'Login',
                    style: AppFonts.interSemiBold(
                      fontSize: 16.sp,
                      color: AppColors.white,
                    ),
                  ),
            ),
          );
        }
      ),
    );
  }

  /// Build register prompt with clickable link
  Widget _buildRegisterPrompt(LoginController controller) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          "Don't have any account? ",
          style: AppFonts.interRegular(
            fontSize: 14.sp,
            color: Colors.grey[700]!,
          ),
        ),
        GestureDetector(
          onTap: controller.navigateToRegister,
          child: Text(
            'Register Now',
            style: AppFonts.interSemiBold(
              fontSize: 14.sp,
              color: AppColors.primaryBlue,
            ),
          ),
        ),
      ],
    );
  }
}
