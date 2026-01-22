import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../utils/app_fonts/app_fonts.dart';
import '../utils/app_colors/app_colors.dart';

/// StatCard widget displays a statistic with icon, value and label
/// Following OOP principles with reusable component design
class StatCard extends StatelessWidget {
  final String iconPath;
  final String value;
  final String label;
  final Color backgroundColor;
  final Color iconColor;
  
  const StatCard({
    super.key,
    required this.iconPath,
    required this.value,
    required this.label,
    this.backgroundColor = Colors.white,
    this.iconColor = const Color(0xFF4CAF50),
  });
  
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 6.w, vertical: 5.h),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(8.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          // Icon
          SizedBox(
            width: 32.w,
            height: 32.h,
            child: Center(
              child: SvgPicture.asset(
                iconPath,
                width: 30.w,
                height: 30.h,
              //  colorFilter: ColorFilter.mode(iconColor, BlendMode.srcIn),
                placeholderBuilder: (context) => Icon(
                  Icons.image_not_supported_outlined,
                  size: 24.w,
                  color: iconColor,
                ),
              ),
            ),
          ),
          SizedBox(width: 3.w),
          // Value and Label
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  value,
                  style: AppFonts.interSemiBold(
                    fontSize: 10.sp,
                    color: AppColors.textPrimary,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                SizedBox(height: 2.h),
                Text(
                  label,
                  style: AppFonts.interRegular(
                    fontSize: 8.sp,
                    color: AppColors.textSecondary,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
