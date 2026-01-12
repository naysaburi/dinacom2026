import 'package:dinacom2026/components/appbar_component.dart';
import 'package:dinacom2026/components/history/ai_analysis_history_card.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:dinacom2026/controllers/ai_analysis/analysis_history_controller.dart';
import 'package:dinacom2026/utils/colors.dart';
import 'package:dinacom2026/utils/apptextstyle.dart';

class AnalysisHistoryPage extends StatelessWidget {
  const AnalysisHistoryPage({super.key});

  @override
  Widget build(BuildContext context) {
    final AnalysisHistoryController controller = Get.put(
      AnalysisHistoryController(),
    );

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBarComponent(
        leftIcon: Icons.menu,
        rightIcon: Icons.notifications_none_rounded,
        onLeftTap: () {},
        onRightTap: () {},
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return Center(
            child: CircularProgressIndicator(color: AppColors.primary),
          );
        }

        if (controller.histories.isEmpty) {
          return Center(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.history_rounded,
                    size: 64,
                    color: AppColors.textHint,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Belum ada analisa',
                    style: AppTextStyle.heading,
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Hasil analisa produk yang kamu buat akan muncul di sini.',
                    style: AppTextStyle.bodySmall,
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          );
        }

        return ListView.separated(
          padding: EdgeInsets.only(left: 15, right: 15, bottom: 15),
          itemCount: controller.histories.length,
          separatorBuilder: (_, __) => const SizedBox(height: 8),
          itemBuilder: (context, index) {
            final item = controller.histories[index];

            return AiAnalysisHistoryCard(
              productName: item.productName,
              productDescription: item.productDescription,
              imageUrl: item.thumbnail,
              generatedAt: item.createdAt,
              onTap: () {
              },
            );
          },
        );
      }),
    );
  }
}
