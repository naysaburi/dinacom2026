import 'package:dinacom2026/components/appbar_component.dart';
import 'package:dinacom2026/components/dashboard/analyze_product_cta_card.dart';
import 'package:dinacom2026/components/dashboard/news_preview_card.dart';
import 'package:dinacom2026/components/dashboard/product_recommendation_card.dart';
import 'package:dinacom2026/components/dashboard/summary_card_component.dart';
import 'package:dinacom2026/routes/routes.dart';
import 'package:dinacom2026/utils/apptextstyle.dart';
import 'package:flutter/material.dart';
import 'package:dinacom2026/utils/colors.dart';
import 'package:get/get.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBarComponent(
        leftIcon: Icons.menu,
        rightIcon: Icons.notifications_none_rounded,
        onLeftTap: () {
        },
        onRightTap: () {
        },
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.only(right: 15, left: 15, bottom: 15),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Expanded(
                    child: SummaryCardComponent(
                      icon: Icons.insights_rounded,
                      title: 'Jumlah Analisa',
                      value: '3',
                    ),
                ),
                SizedBox(width: 10),
                Expanded(
                    child: SummaryCardComponent(
                      icon: Icons.lightbulb,
                      title: 'Produk Terbaru',
                      value: 'Jaket Kulit Pria',
                    ),
                )
              ],
            ),
            SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Expanded(
                  child: SummaryCardComponent(
                    icon: Icons.auto_awesome,
                    title: 'Potensi Produk',
                    value: 'Baggy Jeans',
                  ),
                ),
                SizedBox(width: 10),
                Expanded(
                  child: SummaryCardComponent(
                    icon: Icons.location_city_rounded,
                    title: 'Lokasi Teratas',
                    value: 'Jakarta',
                  ),
                ),
              ],
            ),
            SizedBox(height: 15),
            AnalyzeProductCtaCard(
              onTap: () {
                Get.toNamed(AppRoutes.analysis);
              },
            ),
            SizedBox(height: 15),
            Text(
              'Rekomendasi AI', style: AppTextStyle.subheading,
            ),
            SizedBox(height: 10),
            ProductRecommendationCard(
              productName: 'Tahu Crispy Premium',
              reason:
              'Permintaan tinggi di kalangan mahasiswa, modal kecil, dan cocok dipasarkan lewat TikTok.',
              onTap: () {
                // navigate to detail analysis
              },
            ),
            SizedBox(height: 15),
            Text(
              'Berita Terkini', style: AppTextStyle.subheading,
            ),
            SizedBox(height: 10),
            NewsPreviewCard(
              title: 'AI Mengubah Cara UMKM Menentukan Harga Produk',
              summary:
              'Teknologi AI kini membantu pelaku usaha kecil menentukan harga optimal berbasis data pasar.',
              source: 'AI Business',
              date: 'Hari ini',
              imageUrl: 'https://asset.kompas.com/crops/RdUoO8I5j5WnjcPKT3pHHoFJhf4=/160x0:5000x3226/1200x800/data/photo/2026/01/06/695ce24ecde43.jpg',
              onTap: () {
                // open news detail
              },
            ),
            SizedBox(height: 8),
            NewsPreviewCard(
              title: 'Permudah bisnis UMKM dengan AI',
              summary:
              'Teknologi AI kini membantu pelaku usaha kecil menentukan harga optimal berbasis data pasar.',
              source: 'AI Business',
              date: 'Hari ini',
              imageUrl: 'https://shopee.co.id/inspirasi-shopee/wp-content/uploads/2025/03/umkm-adalah.webp',
              onTap: () {
                // open news detail
              },
            ),
            SizedBox(height: 8),
            NewsPreviewCard(
              title: 'Isu saham gorengan di IHSG',
              summary:
              'Teknologi AI kini membantu pelaku usaha kecil menentukan harga optimal berbasis data pasar.',
              source: 'AI Business',
              date: 'Hari ini',
              imageUrl: 'https://infobanknews.com/wp-content/uploads/2024/12/IMG-20241230-WA0010-1024x682.jpg',
              onTap: () {
              },
            ),
          ],
        ),
      ),
    );
  }
}
