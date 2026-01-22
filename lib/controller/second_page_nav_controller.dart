import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';

/// SecondPageNavController handles business logic for the second page navigation screen
/// Following OOP principles and GetX state management
class SecondPageNavController extends GetxController {
  // Tab selection
  final RxString selectedTab = 'Summary'.obs;
  final RxBool isLoading = false.obs;
  
  // Source/Load toggle
  final RxString selectedView = 'Source'.obs; // 'Source' or 'Load'
  
  // Total Power
  final RxString totalPower = '5.53 kw'.obs;
  
  // Data View
  final RxBool dataViewActive = true.obs;
  final RxString dataView1 = '55505.63'.obs;
  final RxString dataView2 = '58805.63'.obs;
  
  // Data Type 2
  final RxBool dataType2Active = true.obs;
  final RxString dataType2_1 = '55505.63'.obs;
  final RxString dataType2_2 = '58805.63'.obs;
  
  // Data Type 3
  final RxBool dataType3Active = false.obs;
  final RxString dataType3_1 = '55505.63'.obs;
  final RxString dataType3_2 = '58805.63'.obs;
  
  // Bottom buttons data
  final RxList<Map<String, dynamic>> bottomButtons = <Map<String, dynamic>>[
    {'icon': '⚙️', 'label': 'Analysis Pro', 'color': 0xFFFFEB3B},
    {'icon': '🏭', 'label': 'G. Generator', 'color': 0xFFFF9800},
    {'icon': '⚡', 'label': 'Plant Summary', 'color': 0xFFFFEB3B},
    {'icon': '🔥', 'label': 'Natural Gas', 'color': 0xFFFF5252},
    {'icon': '🏭', 'label': 'D. Generator', 'color': 0xFFFF9800},
    {'icon': '💧', 'label': 'Water Process', 'color': 0xFF2196F3},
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
  
  /// Navigate back to first page
  void navigateToFirstPage(BuildContext context) {
    context.pop();
  }
  
  /// Switch between tabs (Summary, SLD, Data)
  void switchTab(String tab) {
    selectedTab.value = tab;
  }
  
  /// Switch between Source and Load
  void switchView(String view) {
    selectedView.value = view;
  }
  
  /// Refresh data
  Future<void> refreshData() async {
    loadData();
    await Future.delayed(const Duration(seconds: 1));
  }
}
