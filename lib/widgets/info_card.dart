import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../utils/app_fonts/app_fonts.dart';
import '../utils/app_colors/app_colors.dart';

/// InfoCard widget displays system information with icon and value
/// Following OOP principles with reusable component design
class InfoCard extends StatelessWidget {
  final String iconPath;
  final String label;
  final String value;
  final Color backgroundColor;
  final Color iconColor;
  
  const InfoCard({
    super.key,
    required this.iconPath,
    required this.label,
    required this.value,
    this.backgroundColor = Colors.white,
    this.iconColor = const Color(0xFF2196F3),
  });
  
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 34.h,
      padding: EdgeInsets.all(1.w),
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
            width: 36.w,
            height: 36.h,
            child: Center(
              child: SvgPicture.asset(
                iconPath,
                width: 20.w,
                height: 20.h,
                colorFilter: ColorFilter.mode(iconColor, BlendMode.srcIn),
                placeholderBuilder: (context) => Icon(
                  Icons.image_not_supported_outlined,
                  size: 20.w,
                  color: iconColor,
                ),
              ),
            ),
          ),
          SizedBox(width: 5.w),
          // Label and Value
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: AppFonts.interRegular(
                    fontSize: 10.sp,
                    color: AppColors.textSecondary,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                SizedBox(height: 4.h),
                Text(
                  value,
                  style: AppFonts.interSemiBold(
                    fontSize: 10.sp,
                    color: AppColors.textPrimary,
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
