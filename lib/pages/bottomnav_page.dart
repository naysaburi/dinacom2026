import 'package:dinacom2026/controllers/bottomnav_controller.dart';
import 'package:dinacom2026/pages/analysis_history_page.dart';
import 'package:dinacom2026/pages/dashboard_page.dart';
import 'package:dinacom2026/pages/history_page.dart';
import 'package:dinacom2026/pages/insight_page.dart';
import 'package:dinacom2026/pages/profile_page.dart';
import 'package:dinacom2026/utils/colors.dart';
import 'package:dinacom2026/utils/apptextstyle.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class BottomnavPage extends StatelessWidget {
  BottomnavPage({super.key});

  final BottomNavController controller = Get.find();

  final List<Widget> pages = const [
    DashboardPage(),
    InsightPage(),
    AnalysisHistoryPage(),
    ProfilePage(),
  ];

  @override
  Widget build(BuildContext context) {
    final args = Get.arguments;

    if (args is int && args >= 0 && args < pages.length) {
      controller.currentIndex.value = args;
    }

    return Obx(
          () => Scaffold(
        backgroundColor: AppColors.background,
        body: pages[controller.currentIndex.value],
        bottomNavigationBar: Container(
          decoration: BoxDecoration(
            color: AppColors.surface,
            border: Border(
              top: BorderSide(
                color: AppColors.border,
              ),
            ),
          ),
          child: BottomNavigationBar(
            type: BottomNavigationBarType.fixed,
            currentIndex: controller.currentIndex.value,
            onTap: (index) => controller.currentIndex.value = index,
            elevation: 0,
            backgroundColor: AppColors.surface,
            selectedItemColor: AppColors.primary,
            unselectedItemColor: AppColors.textSecondary,
            showUnselectedLabels: true,
            selectedLabelStyle: AppTextStyle.label.copyWith(
              color: AppColors.primary,
            ),
            unselectedLabelStyle: AppTextStyle.label.copyWith(
              color: AppColors.textSecondary,
            ),
            items: const [
              BottomNavigationBarItem(
                icon: Icon(Icons.home_filled),
                label: 'Dashboard',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.psychology_alt_outlined),
                label: 'Insight',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.history_rounded),
                label: 'Riwayat',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.settings_outlined),
                label: 'Pengaturan',
              ),
            ],
          ),
        ),
      ),
    );
  }
}
