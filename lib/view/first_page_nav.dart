import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import '../controller/first_page_nav_controller.dart';
import '../utils/app_colors/app_colors.dart';
import '../utils/app_fonts/app_fonts.dart';
import '../utils/custom_assets/custom_assets.dart';
import '../widgets/stat_card.dart';
import '../widgets/info_card.dart';

/// FirstPageNav displays the main dashboard with system statistics and data
/// Following OOP principles and GetX state management pattern
class FirstPageNav extends GetView<FirstPageNavController> {
  const FirstPageNav({super.key});

  @override
  Widget build(BuildContext context) {
    // Initialize controller if not already done
    Get.lazyPut(() => FirstPageNavController());
    
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      appBar: _buildAppBar(),
      body: RefreshIndicator(
        onRefresh: controller.refreshData,
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          child: Column(
            children: [
              _buildNavigateButton(),
              SizedBox(height: 12.h),
              _buildStatsGrid(),
              SizedBox(height: 12.h),
              _buildWeatherSection(),
              SizedBox(height: 12.h),
              _buildDataTable(),
              SizedBox(height: 12.h),
              _buildSystemInfo(),
              SizedBox(height: 12.h),
              _buildInvertersList(),
              SizedBox(height: 20.h),
            ],
          ),
        ),
      ),
    );
  }

  /// Build app bar
  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      backgroundColor: AppColors.white,
      elevation: 0,
      leading: IconButton(
        icon: const Icon(Icons.arrow_back, color: AppColors.textPrimary),
        onPressed: () => Get.back(),
      ),
      title: Text(
        '1st Page',
        style: AppFonts.interSemiBold(
          fontSize: 18.sp,
          color: AppColors.textPrimary,
        ),
      ),
      actions: [
        IconButton(
          icon: const Icon(Icons.notifications_outlined, color: AppColors.textPrimary),
          onPressed: () {},
        ),
      ],
    );
  }

  /// Build navigate button
  Widget _buildNavigateButton() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: Builder(
        builder: (context) => ElevatedButton(
          onPressed: () => controller.navigateToSecondPage(context),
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
                '2nd Page Navigate',
                style: AppFonts.interSemiBold(
                  fontSize: 16.sp,
                  color: AppColors.white,
                ),
              ),
              SizedBox(width: 8.w),
              const Icon(Icons.arrow_forward, size: 20),
            ],
          ),
        ),
      ),
    );
  }

  /// Build stats grid (6 cards in 2 rows)
  Widget _buildStatsGrid() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 5.w),
      child: Obx(() => Column(
        children: [
          Row(
            children: [
              Expanded(
                child: StatCard(
                  iconPath: CustomAssets.icon10000Kw,
                  value: controller.liveAcPower.value,
                  label: 'Live AC Power',
                  iconColor: const Color(0xFF4CAF50),
                ),
              ),
              SizedBox(width: 8.w),
              Expanded(
                child: StatCard(
                  iconPath: CustomAssets.icon8258,
                  value: controller.plantGeneration.value,
                  label: 'Plant Generation',
                  iconColor: const Color(0xFF00BCD4),
                ),
              ),
              SizedBox(width: 8.w),
              Expanded(
                child: StatCard(
                  iconPath: CustomAssets.icon8561,
                  value: controller.livePr.value,
                  label: 'Live PR',
                  iconColor: const Color(0xFF9C27B0),
                ),
              ),
            ],
          ),
          SizedBox(height: 8.h),
          Row(
            children: [
              Expanded(
                child: StatCard(
                  iconPath: CustomAssets.icon2758,
                  value: controller.cumulativePr.value,
                  label: 'Cumulative PR',
                  iconColor: const Color(0xFF2196F3),
                ),
              ),
              SizedBox(width: 8.w),
              Expanded(
                child: StatCard(
                  iconPath: CustomAssets.icon1000Taka,
                  value: controller.returnPvInvestment.value,
                  label: 'Return PV Investment',
                  iconColor: const Color(0xFFFF9800),
                ),
              ),
              SizedBox(width: 8.w),
              Expanded(
                child: StatCard(
                  iconPath: CustomAssets.icon10000Kwh,
                  value: controller.totalEnergy.value,
                  label: 'Total Energy',
                  iconColor: const Color(0xFFE91E63),
                ),
              ),
            ],
          ),
        ],
      )),
    );
  }

  /// Build weather section with module temperature
  Widget _buildWeatherSection() {
    // Get current time and determine which temperature image to show
    final now = DateTime.now();
    final hour = now.hour;
    
    String temperatureImage;
    
    // Time-based temperature display
    // 11:00 AM - 12:00 PM -> 17°C (morning)
    // 12:00 PM - 01:00 PM -> 30°C (noon/hot)
    // 02:30 PM - 03:30 PM -> 19°C (evening)
    if (hour >= 11 && hour < 12) {
      temperatureImage = CustomAssets.degree17;
    } else if (hour >= 12 && hour < 13) {
      temperatureImage = CustomAssets.degree30;
    } else if (hour >= 14 && hour < 16) {
      temperatureImage = CustomAssets.degree19;
    } else {
      // Default based on time of day
      if (hour >= 6 && hour < 12) {
        temperatureImage = CustomAssets.degree17;
      } else if (hour >= 12 && hour < 18) {
        temperatureImage = CustomAssets.degree30;
      } else {
        temperatureImage = CustomAssets.degree19;
      }
    }
    
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 6.w),
      child: Row(
        children: [
          // Temperature card with time-based image
          Expanded(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(8.r),
              child: Image.asset(
                temperatureImage,
                width: double.infinity,
                height: 80.h,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    height: 80.h,
                    decoration: BoxDecoration(
                      color: Colors.blue.shade50,
                      borderRadius: BorderRadius.circular(8.r),
                    ),
                    child: Center(
                      child: Icon(
                        Icons.thermostat,
                        size: 40.w,
                        color: Colors.blue,
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// Build data table with Yesterday's and Today's data
  Widget _buildDataTable() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 6.w),
      child: Container(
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
        child: Obx(() => Column(
          children: [
            // Tab buttons
            Row(
              children: [
                Expanded(
                  child: InkWell(
                    onTap: () => controller.switchTab('Yesterday\'s Data'),
                    child: Container(
                      padding: EdgeInsets.symmetric(vertical: 14.h),
                      decoration: BoxDecoration(
                        border: Border(
                          bottom: BorderSide(
                            color: controller.selectedTab.value == 'Yesterday\'s Data'
                                ? AppColors.primaryBlue
                                : Colors.transparent,
                            width: 2,
                          ),
                        ),
                      ),
                      child: Text(
                        'Yesterday\'s Data',
                        textAlign: TextAlign.center,
                        style: AppFonts.interSemiBold(
                          fontSize: 13.sp,
                          color: controller.selectedTab.value == 'Yesterday\'s Data'
                              ? AppColors.primaryBlue
                              : AppColors.textSecondary,
                        ),
                      ),
                    ),
                  ),
                ),
                Expanded(
                  child: InkWell(
                    onTap: () => controller.switchTab('Today\'s Data'),
                    child: Container(
                      padding: EdgeInsets.symmetric(vertical: 14.h),
                      decoration: BoxDecoration(
                        border: Border(
                          bottom: BorderSide(
                            color: controller.selectedTab.value == 'Today\'s Data'
                                ? AppColors.primaryBlue
                                : Colors.transparent,
                            width: 2,
                          ),
                        ),
                      ),
                      child: Text(
                        'Today\'s Data',
                        textAlign: TextAlign.center,
                        style: AppFonts.interSemiBold(
                          fontSize: 13.sp,
                          color: controller.selectedTab.value == 'Today\'s Data'
                              ? AppColors.primaryBlue
                              : AppColors.textSecondary,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
            // Data rows
            Padding(
              padding: EdgeInsets.all(16.w),
              child: Column(
                children: [
                  _buildDataRow(
                    'AC Max Power',
                    controller.yesterdayAcMaxPower.value,
                    controller.todayAcMaxPower.value,
                  ),
                  _buildDivider(),
                  _buildDataRow(
                    'Net Energy',
                    controller.yesterdayNetEnergy.value,
                    controller.todayNetEnergy.value,
                  ),
                  _buildDivider(),
                  _buildDataRow(
                    'Specific Yield',
                    controller.yesterdaySpecificYield.value,
                    controller.todaySpecificYield.value,
                  ),
                  _buildDivider(),
                  _buildDataRow(
                    'Net Energy',
                    controller.yesterdayNetEnergy.value,
                    controller.todayNetEnergy.value,
                  ),
                  _buildDivider(),
                  _buildDataRow(
                    'Specific Yield',
                    controller.yesterdaySpecificYield.value,
                    controller.todaySpecificYield.value,
                  ),
                ],
              ),
            ),
          ],
        )),
      ),
    );
  }

  /// Build data row for table
  Widget _buildDataRow(String label, String yesterdayValue, String todayValue) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 8.h),
      child: Row(
        children: [
          Expanded(
            flex: 2,
            child: Text(
              label,
              style: AppFonts.interRegular(
                fontSize: 12.sp,
                color: AppColors.textPrimary,
              ),
            ),
          ),
          Expanded(
            flex: 2,
            child: Text(
              yesterdayValue,
              textAlign: TextAlign.center,
              style: AppFonts.interSemiBold(
                fontSize: 12.sp,
                color: AppColors.textSecondary,
              ),
            ),
          ),
          Expanded(
            flex: 2,
            child: Text(
              todayValue,
              textAlign: TextAlign.right,
              style: AppFonts.interSemiBold(
                fontSize: 12.sp,
                color: AppColors.textSecondary,
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// Build divider
  Widget _buildDivider() {
    return Divider(
      height: 1.h,
      color: const Color(0xFFE0E0E0),
    );
  }

  /// Build system info section
  Widget _buildSystemInfo() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 6.w),
      child: Obx(() => Column(
        children: [
          // Info banner
          Container(
            padding: EdgeInsets.all(12.w),
            decoration: BoxDecoration(
              color: const Color(0xFFE3F2FD),
              borderRadius: BorderRadius.circular(8.r),
            ),
            child: Row(
              children: [
                SvgPicture.asset(
                  CustomAssets.iconTotalNumOfPvModule,
                  width: 24.w,
                  height: 24.h,

                ),
                SizedBox(width: 12.w),
                Expanded(
                  child: RichText(
                    text: TextSpan(
                      children: [
                        TextSpan(
                          text: 'Total Num of PV Module : ',
                          style: AppFonts.interRegular(
                            fontSize: 12.sp,
                            color: AppColors.textPrimary,
                          ),
                        ),
                        TextSpan(
                          text: controller.totalPvModules.value,
                          style: AppFonts.interBold(
                            fontSize: 12.sp,
                            color: AppColors.textPrimary,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 12.h),
          // Info grid
          Row(
            children: [
              Expanded(
                child: InfoCard(
                  iconPath: CustomAssets.iconTotalAcCapacity,
                  label: 'Total AC Capacity',
                  value: controller.totalAcCapacity.value,
                  iconColor: const Color(0xFF2196F3),
                ),
              ),
              SizedBox(width: 8.w),
              Expanded(
                child: InfoCard(
                  iconPath: CustomAssets.iconTotalDcCapacity,
                  label: 'Total DC Capacity',
                  value: controller.totalDcCapacity.value,
                  iconColor: const Color(0xFF2196F3),
                ),
              ),
            ],
          ),
          SizedBox(height: 8.h),
          Row(
            children: [
              Expanded(
                child: InfoCard(
                  iconPath: CustomAssets.iconDateOfCommissioning,
                  label: 'Date of Commissioning',
                  value: controller.dateOfCommissioning.value,
                  iconColor: const Color(0xFF2196F3),
                ),
              ),
              SizedBox(width: 8.w),
              Expanded(
                child: InfoCard(
                  iconPath: CustomAssets.iconNumberOfInverter,
                  label: 'Number of Inverter',
                  value: controller.numberOfInverter.value,
                  iconColor: const Color(0xFF2196F3),
                ),
              ),
            ],
          ),
          SizedBox(height: 8.h),
          Row(
            children: [
              Expanded(
                child: InfoCard(
                  iconPath: CustomAssets.iconTotalAcCapacity,
                  label: 'Total AC Capacity',
                  value: controller.totalAcCapacity.value,
                  iconColor: const Color(0xFF2196F3),
                ),
              ),
              SizedBox(width: 8.w),
              Expanded(
                child: InfoCard(
                  iconPath: CustomAssets.iconTotalDcCapacity,
                  label: 'Total DC Capacity',
                  value: controller.totalDcCapacity.value,
                  iconColor: const Color(0xFF2196F3),
                ),
              ),
            ],
          ),
        ],
      )),
    );
  }

  /// Build inverters list section
  Widget _buildInvertersList() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: Obx(() => Column(
        children: controller.inverterList.map((inverter) {
          return Padding(
            padding: EdgeInsets.only(bottom: 12.h),
            child: _buildInverterCard(inverter),
          );
        }).toList(),
      )),
    );
  }

  /// Build inverter card
  Widget _buildInverterCard(Map<String, dynamic> inverter) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.only(top: 12.h, left: 6.w, right: 6.w, bottom: 16.h),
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
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                inverter['name'],
                style: AppFonts.interBold(
                  fontSize: 14.sp,
                  color: AppColors.textPrimary,
                ),
              ),
              Row(
                children: [
                  SvgPicture.asset(
                    CustomAssets.icon495505Kwp,
                    width: 16.w,
                    height: 16.h,
                    colorFilter: const ColorFilter.mode(
                      Color(0xFF2196F3),
                      BlendMode.srcIn,
                    ),
                  ),
                  SizedBox(width: 6.w),
                  Text(
                    inverter['capacity'],
                    style: AppFonts.interSemiBold(
                      fontSize: 12.sp,
                      color: const Color(0xFF2196F3),
                    ),
                  ),
                ],
              ),
            ],
          ),
          SizedBox(height: 5.h),
          // Divider line
          Divider(
            height: 1.h,
            thickness: 1,
            color: const Color(0xFFE0E0E0),
          ),
          SizedBox(height: 14.h),
          // Stats
          Row(
            children: [
              Expanded(
                child: _buildInverterStat(
                  CustomAssets.iconLifetimeEnergy,
                  'Lifetime Energy',
                  inverter['lifetimeEnergy'],
                  const Color(0xFF00BCD4),
                ),
              ),
              SizedBox(width: 12.w),
              Expanded(
                child: _buildInverterStat(
                  CustomAssets.icon1000Taka,
                  'Today Energy',
                  inverter['todayEnergy'],
                  const Color(0xFFFFC107),
                ),
              ),
            ],
          ),
          SizedBox(height: 10.h),
          Row(
            children: [
              Expanded(
                child: _buildInverterStat(
                  CustomAssets.iconPrevMeterEnergy,
                  'Prev. Meter Energy',
                  inverter['prevMeterEnergy'],
                  const Color(0xFFFF9800),
                ),
              ),
              SizedBox(width: 12.w),
              Expanded(
                child: _buildInverterStat(
                  CustomAssets.iconLivePower,
                  'Live Power',
                  inverter['livePower'],
                  const Color(0xFF9C27B0),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  /// Build inverter stat item
  Widget _buildInverterStat(String iconPath, String label, String value, Color color) {
    return Row(
      children: [
        SizedBox(
          width: 32.w,
          height: 32.h,
          child: Center(
            child: SvgPicture.asset(
              iconPath,
              width: 24.w,
              height: 24.h,
              colorFilter: ColorFilter.mode(color, BlendMode.srcIn),
              placeholderBuilder: (context) => Icon(
                Icons.image_not_supported_outlined,
                size: 24.w,
                color: color,
              ),
            ),
          ),
        ),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: AppFonts.interRegular(
                  fontSize: 9.sp,
                  color: AppColors.textSecondary,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              SizedBox(height: 2.h),
              Text(
                value,
                style: AppFonts.interSemiBold(
                  fontSize: 11.sp,
                  color: AppColors.textPrimary,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ],
    );
  }
}
