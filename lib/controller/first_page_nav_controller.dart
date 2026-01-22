import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:kawsar_project/routes/app_path.dart';

/// FirstPageNavController handles business logic for the first page navigation screen
/// Following OOP principles and GetX state management
class FirstPageNavController extends GetxController {
  // Reactive variables for data
  final RxString selectedTab = 'Yesterday\'s Data'.obs;
  final RxBool isLoading = false.obs;
  
  // Stats data
  final RxString liveAcPower = '10000 kW'.obs;
  final RxString plantGeneration = '82.58 %'.obs;
  final RxString livePr = '85.61 %'.obs;
  final RxString cumulativePr = '27.58 %'.obs;
  final RxString returnPvInvestment = '10000 ৳'.obs;
  final RxString totalEnergy = '10000 kWh'.obs;
  
  // Module temperature data
  final RxString moduleTemperature = '17°C'.obs;
  
  // Wind and weather data
  final RxString windSpeed = '26 MPH / NW'.obs;
  final RxString effectiveIrradiation = '15.20 w/m²'.obs;
  
  // Yesterday's data
  final RxString yesterdayAcMaxPower = '1636.50 kW'.obs;
  final RxString yesterdayNetEnergy = '6439.16 kWh'.obs;
  final RxString yesterdaySpecificYield = '1.25 kWh/kWp'.obs;
  
  // Today's data
  final RxString todayAcMaxPower = '2121.88 kW'.obs;
  final RxString todayNetEnergy = '4875.77 kWh'.obs;
  final RxString todaySpecificYield = '0.94 kWh/kWp'.obs;
  
  // System info
  final RxString totalPvModules = '6372 pcs. (585 Wp each)'.obs;
  final RxString totalAcCapacity = '3000 kW'.obs;
  final RxString totalDcCapacity = '3.727 MWp'.obs;
  final RxString dateOfCommissioning = '17/07/2024'.obs;
  final RxString numberOfInverter = '30'.obs;
  
  // Inverter data
  final RxList<Map<String, dynamic>> inverterList = <Map<String, dynamic>>[
    {
      'name': 'LT_01',
      'capacity': '495.505 kWp / 440 kW',
      'lifetimeEnergy': '352.96 MWh',
      'prevMeterEnergy': '0.00 MWh',
      'todayEnergy': '273.69 kWh',
      'livePower': '352.96 MWh',
    },
    {
      'name': 'LT_01',
      'capacity': '495.505 kWp / 440 kW',
      'lifetimeEnergy': '352.96 MWh',
      'prevMeterEnergy': '0.00 MWh',
      'todayEnergy': '273.69 kWh',
      'livePower': '352.96 MWh',
    },
  ].obs;
  
  @override
  void onInit() {
    super.onInit();
    loadData();
  }
  
  /// Load initial data
  void loadData() {
    isLoading.value = true;
    // Simulate API call
    Future.delayed(const Duration(seconds: 1), () {
      isLoading.value = false;
    });
  }
  
  /// Navigate to second page
  void navigateToSecondPage(BuildContext context) {
    context.push(AppPath.secondPageNav);
  }
  
  /// Switch between Yesterday's Data and Today's Data
  void switchTab(String tab) {
    selectedTab.value = tab;
  }
  
  /// Refresh data
  Future<void> refreshData() async {
    loadData();
    await Future.delayed(const Duration(seconds: 1));
  }
}
