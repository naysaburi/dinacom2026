import 'package:flutter/material.dart';
import 'package:dinacom2026/utils/colors.dart';
import 'package:dinacom2026/utils/apptextstyle.dart';

class AnalyzeProductCtaCard extends StatelessWidget {
  final VoidCallback onTap;

  const AnalyzeProductCtaCard({
    super.key,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: AppColors.primary,
          borderRadius: BorderRadius.circular(18),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.02),
              blurRadius: 1,
              offset: const Offset(0.6, 0.6),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: AppColors.primaryLight,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                Icons.psychology_alt_outlined,
                size: 24,
                color: AppColors.primary,
              ),
            ),

            const SizedBox(width: 14),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Analisa Produkmu Sekarang!',
                    style: AppTextStyle.cardTitle.copyWith(color: Colors.white),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Dapatkan insight AI tentang market, harga, dan strategi',
                    style: AppTextStyle.bodySmall.copyWith(color: Colors.white),
                  ),
                ],
              ),
            ),

            Icon(
              Icons.arrow_forward_ios,
              size: 16,
              color: Colors.white,
            )
          ],
        ),
      ),
    );
  }
}
