import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:kawsar_project/utils/custom_assets/custom_assets.dart';
import '../controller/second_page_nav_controller.dart';
import '../utils/app_colors/app_colors.dart';
import '../utils/app_fonts/app_fonts.dart';

/// SecondPageNav displays the power monitoring dashboard
class SecondPageNav extends StatelessWidget {
  const SecondPageNav({super.key});

  @override
  Widget build(BuildContext context) {
    // Ensure controller is initialized before building
    final controller = Get.put(SecondPageNavController());

    return Scaffold(
      backgroundColor: const Color(0xFFE8F5F8),
      appBar: _buildAppBar(context),
      body: RefreshIndicator(
        onRefresh: controller.refreshData,
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          child: Column(
            children: [
              SizedBox(height: 16.h),
              _buildNavigateButton(context),
              SizedBox(height: 16.h),
              _buildMainCard(controller),
              SizedBox(height: 16.h),
              _buildBottomButtons(),
              SizedBox(height: 20.h),
            ],
          ),
        ),
      ),
    );
  }

  PreferredSizeWidget _buildAppBar(BuildContext context) {
    return AppBar(
      backgroundColor: AppColors.white,
      elevation: 0,
      leading: IconButton(
        icon: const Icon(Icons.arrow_back, color: AppColors.black),
        onPressed: () => context.pop(),
      ),
      title: Text(
        '2nd Page',
        style: AppFonts.interBold(
          fontSize: 18.sp,
          color: AppColors.textPrimary,
        ),
      ),
      centerTitle: true,
      actions: [
        Stack(
          children: [
            IconButton(
              icon: const Icon(
                Icons.notifications_outlined,
                color: AppColors.black,
              ),
              onPressed: () {},
            ),
            Positioned(
              right: 10.w,
              top: 10.h,
              child: Container(
                width: 8.w,
                height: 8.h,
                decoration: const BoxDecoration(
                  color: Colors.red,
                  shape: BoxShape.circle,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildNavigateButton(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: ElevatedButton(
        onPressed: () => context.pop(),
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFF00BCD4),
          foregroundColor: AppColors.white,
          minimumSize: Size(double.infinity, 48.h),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8.r),
          ),
          elevation: 0,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              '1st Page Navigate',
              style: AppFonts.interSemiBold(
                fontSize: 16.sp,
                color: AppColors.white,
              ),
            ),
            SizedBox(width: 8.w),
            Icon(Icons.arrow_forward, size: 20.w),
          ],
        ),
      ),
    );
  }

  Widget _buildMainCard(SecondPageNavController controller) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(16.r),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.08),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          children: [
            _buildTabBar(controller),
            _buildElectricitySection(),
            _buildSourceLoadToggle(controller),
            SizedBox(height: 12.h),
            _buildDataCards(controller),
            SizedBox(height: 12.h),
          ],
        ),
      ),
    );
  }

  Widget _buildTabBar(SecondPageNavController controller) {
    return Padding(
      padding: EdgeInsets.fromLTRB(16.w, 16.h, 16.w, 0),
      child: Obx(
        () => Row(
          children: [
            _buildTabButton('Summary', controller),
            SizedBox(width: 8.w),
            _buildTabButton('SLD', controller),
            SizedBox(width: 8.w),
            _buildTabButton('Data', controller),
          ],
        ),
      ),
    );
  }

  Widget _buildTabButton(String label, SecondPageNavController controller) {
    final isSelected = controller.selectedTab.value == label;
    return Expanded(
      child: InkWell(
        onTap: () => controller.switchTab(label),
        child: Container(
          padding: EdgeInsets.symmetric(vertical: 10.h),
          decoration: BoxDecoration(
            color: isSelected
                ? const Color(0xFF2196F3)
                : const Color(0xFFF5F5F5),
            borderRadius: BorderRadius.circular(8.r),
          ),
          child: Center(
            child: Text(
              label,
              style: AppFonts.interSemiBold(
                fontSize: 14.sp,
                color: isSelected ? AppColors.white : const Color(0xFF9E9E9E),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildElectricitySection() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
      child: Column(
        children: [
          Text(
            'Electricity',
            style: AppFonts.interMedium(
              fontSize: 14.sp,
              color: const Color(0xFF9E9E9E),
            ),
          ),
          SizedBox(height: 20.h),
          SizedBox(
            width: 200.w,
            height: 200.h,
            child: Stack(
              children: [
                Center(
                  child: SizedBox(
                    width: 200.w,
                    height: 200.h,
                    child: CircularProgressIndicator(
                      value: 0.70,
                      strokeWidth: 28.w,
                      backgroundColor: const Color(0xFFE3F2FD),
                      valueColor: const AlwaysStoppedAnimation<Color>(
                        Color(0xFF2196F3),
                      ),
                    ),
                  ),
                ),
                Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'Total Power',
                        style: AppFonts.interRegular(
                          fontSize: 12.sp,
                          color: const Color(0xFF9E9E9E),
                        ),
                      ),
                      SizedBox(height: 4.h),
                      Text(
                        '5.53 kw',
                        style: AppFonts.interBold(
                          fontSize: 24.sp,
                          color: AppColors.textPrimary,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSourceLoadToggle(SecondPageNavController controller) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: Obx(
        () => Container(
          decoration: BoxDecoration(
            color: const Color(0xFFF5F5F5),
            borderRadius: BorderRadius.circular(8.r),
            border: Border.all(color: const Color(0xFFE0E0E0), width: 1),
          ),
          child: Row(
            children: [
              Expanded(
                child: InkWell(
                  onTap: () => controller.switchView('Source'),
                  child: Container(
                    padding: EdgeInsets.symmetric(vertical: 10.h),
                    decoration: BoxDecoration(
                      color: controller.selectedView.value == 'Source'
                          ? const Color(0xFF2196F3)
                          : Colors.transparent,
                      borderRadius: BorderRadius.circular(8.r),
                    ),
                    child: Center(
                      child: Text(
                        'Source',
                        style: AppFonts.interSemiBold(
                          fontSize: 14.sp,
                          color: controller.selectedView.value == 'Source'
                              ? AppColors.white
                              : const Color(0xFF9E9E9E),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              Expanded(
                child: InkWell(
                  onTap: () => controller.switchView('Load'),
                  child: Container(
                    padding: EdgeInsets.symmetric(vertical: 10.h,horizontal: 10.w),
                    decoration: BoxDecoration(
                      color: controller.selectedView.value == 'Load'
                          ? const Color(0xFF2196F3)
                          : Colors.transparent,
                      borderRadius: BorderRadius.circular(8.r),
                    ),
                    child: Center(
                      child: Text(
                        'Load',
                        style: AppFonts.interSemiBold(
                          fontSize: 14.sp,
                          color: controller.selectedView.value == 'Load'
                              ? AppColors.white
                              : const Color(0xFF9E9E9E),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDataCards(SecondPageNavController controller) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: Column(
        children: [
          _buildDataCard(
            icon: CustomAssets.iconSolarCell1,
            iconBg: const Color(0xFFE3F2FD),
            title: 'Data View',
            statusText: 'Active',
            statusColor: const Color(0xFF4CAF50),
            badge: '288×38',
            badgeColor: const Color(0xFF2196F3),
            data1: '55505.63',
            data2: '58805.63',
          ),
          SizedBox(height: 10.h),
          _buildDataCard(
            icon: CustomAssets.iconNumberOfInverter,
            iconBg: const Color(0xFFFFF3E0),
            title: 'Data Type 2',
            statusText: 'Active',
            statusColor: const Color(0xFF4CAF50),
            badge: 'Atesh Activity',
            badgeColor: const Color(0xFFFF9800),
            data1: '55505.63',
            data2: '58805.63',
          ),
          SizedBox(height: 10.h),
          _buildDataCard(
            icon: CustomAssets.iconTotalAcCapacity,
            iconBg: const Color(0xFFE8F5E9),
            title: 'Data Type 3',
            statusText: 'Inactive',
            statusColor: const Color(0xFFF44336),
            badge: null,
            badgeColor: null,
            data1: '55505.63',
            data2: '58805.63',
          ),
        ],
      ),
    );
  }

  Widget _buildDataCard({
    required String icon,
    required Color iconBg,
    required String title,
    required String statusText,
    required Color statusColor,
    String? badge,
    Color? badgeColor,
    required String data1,
    required String data2,
  }) {
    return Container(
      padding: EdgeInsets.all(12.w),
      decoration: BoxDecoration(
        color: const Color(0xFFF8F9FA),
        borderRadius: BorderRadius.circular(8.r),
        border: Border.all(color: const Color(0xFFE0E0E0), width: 1),
      ),
      child: Row(
        children: [
          Container(
            width: 48.w,
            height: 48.h,
            decoration: BoxDecoration(
              color: iconBg,
              borderRadius: BorderRadius.circular(8.r),
            ),
            child: Center(
              child: SvgPicture.asset(
                icon,
                width: 28.w,
                height: 28.h,

              ),
            ),
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    if (badge != null) ...[
                      Container(

                        decoration: BoxDecoration(
                          color: badgeColor,
                          borderRadius: BorderRadius.circular(4.r),
                        ),

                      ),
                      SizedBox(width: 6.w),
                    ],
                    Text(
                      title,
                      style: AppFonts.interSemiBold(
                        fontSize: 13.sp,
                        color: AppColors.textPrimary,
                      ),
                    ),
                    SizedBox(width: 6.w),
                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 6.w,
                        vertical: 2.h,
                      ),
                      decoration: BoxDecoration(
                        color: statusColor.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(4.r),
                      ),
                      child: Text(
                        '($statusText)',
                        style: AppFonts.interMedium(
                          fontSize: 9.sp,
                          color: statusColor,
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 6.h),
                Text(
                  'Data 1    : $data1',
                  style: AppFonts.interRegular(
                    fontSize: 11.sp,
                    color: const Color(0xFF757575),
                  ),
                ),
                SizedBox(height: 2.h),
                Text(
                  'Data 2    : $data2',
                  style: AppFonts.interRegular(
                    fontSize: 11.sp,
                    color: const Color(0xFF757575),
                  ),
                ),
              ],
            ),
          ),
          Icon(Icons.chevron_right, color: const Color(0xFF9E9E9E), size: 24.w),
        ],
      ),
    );
  }

  Widget _buildBottomButtons() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: GridView.count(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        crossAxisCount: 2,
        crossAxisSpacing: 12.w,
        mainAxisSpacing: 12.h,
        childAspectRatio: 2.5,
        children: [
          _buildBottomButton(
            icon: CustomAssets.iconDataView,
            label: 'Analysis Pro',
            bgColor: const Color(0xFFE3F2FD),
            iconColor: const Color(0xFF2196F3),
          ),
          _buildBottomButton(
            icon: CustomAssets.iconNumberOfInverter,
            label: 'G. Generator',
            bgColor: const Color(0xFFFFF3E0),
            iconColor: const Color(0xFFFF9800),
          ),
          _buildBottomButton(
            icon: CustomAssets.iconLivePower,
            label: 'Plant Summary',
            bgColor: const Color(0xFFFFF3E0),
            iconColor: const Color(0xFFFF9800),
          ),
          _buildBottomButton(
            icon: CustomAssets.iconLifetimeEnergy,
            label: 'Natural Gas',
            bgColor: const Color(0xFFFFEBEE),
            iconColor: const Color(0xFFF44336),
          ),
          _buildBottomButton(
            icon: CustomAssets.iconNumberOfInverter,
            label: 'D. Generator',
            bgColor: const Color(0xFFFFF3E0),
            iconColor: const Color(0xFFFF9800),
          ),
          _buildBottomButton(
            icon: CustomAssets.iconTotalDcCapacity,
            label: 'Water Process',
            bgColor: const Color(0xFFE8F5E9),
            iconColor: const Color(0xFF4CAF50),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomButton({
    required String icon,
    required String label,
    required Color bgColor,
    required Color iconColor,
  }) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 10.h),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(12.r),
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
          Container(
            width: 36.w,
            height: 36.h,
            decoration: BoxDecoration(
              color: bgColor,
              borderRadius: BorderRadius.circular(8.r),
            ),
            child: Center(
              child: SvgPicture.asset(
                icon,
                width: 20.w,
                height: 20.h,
                colorFilter: ColorFilter.mode(
                  iconColor,
                  BlendMode.srcIn,
                ),
              ),
            ),
          ),
          SizedBox(width: 8.w),
          Expanded(
            child: Text(
              label,
              style: AppFonts.interSemiBold(
                fontSize: 12.sp,
                color: AppColors.textPrimary,
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }
}
