import 'package:dinacom2026/models/ai_analysis/ai_analysis_response.dart';
import 'package:flutter/material.dart';
import 'analysis_section_card.dart';
import 'package:dinacom2026/utils/apptextstyle.dart';
import 'package:dinacom2026/utils/colors.dart';

class PossibilityBuyerSection extends StatelessWidget {
  final TargetMarket buyer;

  const PossibilityBuyerSection({
    super.key,
    required this.buyer,
  });

  @override
  Widget build(BuildContext context) {
    return AnalysisSectionCard(
      title: 'Buyer Paling Potensial',
      icon: Icons.trending_up_rounded,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: AppColors.primaryLight,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              children: [
                Icon(
                  Icons.auto_awesome,
                  size: 18,
                  color: AppColors.primary,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    'AI mengidentifikasi buyer dengan potensi konversi tertinggi berdasarkan data perilaku dan demografi.',
                    style: AppTextStyle.bodySmall.copyWith(
                      color: AppColors.primary,
                    ),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 14),

          Row(
            children: [
              Expanded(
                child: _InsightBox(
                  label: 'Gender',
                  value: buyer.gender,
                  icon: Icons.person_outline,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _InsightBox(
                  label: 'Usia',
                  value: buyer.usia,
                  icon: Icons.cake_outlined,
                ),
              ),
            ],
          ),

          const SizedBox(height: 10),

          _InsightBox(
            label: 'Lokasi Utama',
            value: buyer.location,
            icon: Icons.location_on_outlined,
            isWide: true,
          ),

          const SizedBox(height: 14),

          Text(
            'Perilaku Utama',
            style: AppTextStyle.caption.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 8),

          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: buyer.behaviour.map((item) {
              return Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: AppColors.primaryLight,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  item,
                  style: AppTextStyle.caption.copyWith(
                    color: AppColors.primary,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }
}

class _InsightBox extends StatelessWidget {
  final String label;
  final String value;
  final IconData icon;
  final bool isWide;

  const _InsightBox({
    required this.label,
    required this.value,
    required this.icon,
    this.isWide = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: isWide ? double.infinity : null,
      padding: const EdgeInsets.symmetric(
        horizontal: 12,
        vertical: 10,
      ),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        children: [
          Icon(
            icon,
            size: 18,
            color: AppColors.textSecondary,
          ),
          const SizedBox(width: 8),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: AppTextStyle.caption,
              ),
              Text(
                value,
                style: AppTextStyle.cardTitle,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
