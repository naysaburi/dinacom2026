import 'package:dinacom2026/components/analysis/marketing_strategy_section.dart';
import 'package:dinacom2026/components/analysis/possibility_buyer_section.dart';
import 'package:dinacom2026/components/analysis/save_result_button.dart';
import 'package:dinacom2026/components/analysis/swot_section.dart';
import 'package:dinacom2026/components/analysis/target_market_section.dart';
import 'package:dinacom2026/components/appbar_title_component.dart';
import 'package:dinacom2026/controllers/ai_analysis/analysis_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:dinacom2026/utils/colors.dart';
import 'package:dinacom2026/components/analysis/generate_button.dart';
import 'package:dinacom2026/components/analysis/product_description_input.dart';
import 'package:dinacom2026/components/analysis/product_image_input.dart';
import 'package:dinacom2026/components/analysis/product_name_input.dart';

class AnalysisPage extends StatelessWidget {
  AnalysisPage({super.key});

  final AnalysisController controller = Get.put(AnalysisController());

  final nameController = TextEditingController();
  final descController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBarTitleComponent(
        title: 'Analisa Produk',
        leftIcon: Icons.arrow_back_ios_new,
        rightIcon: Icons.help_outline_rounded,
        onLeftTap: () => Navigator.pop(context),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(15, 15, 15, 30),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ProductNameInput(controller: nameController),
            const SizedBox(height: 16),

            ProductImageInput(
              onTap: () {
              },
            ),
            const SizedBox(height: 16),

            ProductDescriptionInput(controller: descController),
            const SizedBox(height: 25),

            Obx(() => GenerateButton(
              isLoading: controller.isLoading.value,
              onPressed: () {
                controller.analyzeProduct(
                  namaProduk: nameController.text,
                  deskripsiProduk: descController.text,
                );
              },
            )),

            const SizedBox(height: 30),

            Obx(() {
              final result = controller.result.value;

              if (controller.isLoading.value) {
                return Padding(
                  padding: const EdgeInsets.only(top: 20),
                  child: Center(
                    child: CircularProgressIndicator(
                      color: AppColors.primary,
                    ),
                  ),
                );
              }

              if (result == null) {
                return const SizedBox.shrink();
              }

              return Column(
                children: [
                  TargetMarketSection(
                    targetMarkets: result.targetMarket,
                  ),
                  const SizedBox(height: 14),

                  PossibilityBuyerSection(
                    buyer: result.possibilityBuyer,
                  ),
                  const SizedBox(height: 14),

                  MarketingStrategySection(
                    strategy: result.strategiMarketing,
                  ),

                  const SizedBox(height: 14),

                  SwotSection(
                    s: result.swot.s,
                    w: result.swot.w,
                    o: result.swot.o,
                    t: result.swot.t,
                  ),

                  SizedBox(height: 14),
                  SaveResultButton(
                    onPressed: () {
                    },
                  ),

                  const SizedBox(height: 20),
                ],
              );
            }),
          ],
        ),
      ),
    );
  }
}
