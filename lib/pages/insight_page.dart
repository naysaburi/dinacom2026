import 'package:dinacom2026/components/appbar_component.dart';
import 'package:dinacom2026/components/dashboard/news_preview_card.dart';
import 'package:dinacom2026/components/searchfield_component.dart';
import 'package:dinacom2026/utils/apptextstyle.dart';
import 'package:dinacom2026/utils/colors.dart';
import 'package:flutter/material.dart';

class InsightPage extends StatelessWidget {

  const InsightPage({super.key});

  @override
  Widget build(BuildContext context) {
    final searchController = TextEditingController();

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBarComponent(
        leftIcon: Icons.menu,
        rightIcon: Icons.notifications_none_rounded,
        onLeftTap: () {
          // open drawer
        },
        onRightTap: () {
          // open profile
        },
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.only(top: 5, right: 15, left: 15, bottom: 15),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SearchFieldComponent(
              controller: searchController,
              hintText: 'Cari berita atau insight...',
              onChanged: (value) {
              },
              onClear: () {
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
                // open news detail
              },
            ),
          ],
        ),
      ),
    );
  }
}
