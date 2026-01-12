import 'package:dinacom2026/models/ai_analysis/ai_analysis_response.dart';
import 'package:flutter/material.dart';
import 'analysis_section_card.dart';
import 'package:dinacom2026/utils/apptextstyle.dart';
import 'package:dinacom2026/utils/colors.dart';

class TargetMarketSection extends StatelessWidget {
  final List<TargetMarket> targetMarkets;

  const TargetMarketSection({
    super.key,
    required this.targetMarkets,
  });

  @override
  Widget build(BuildContext context) {
    return AnalysisSectionCard(
      title: 'Target Market',
      icon: Icons.groups_rounded,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: targetMarkets.asMap().entries.map((entry) {
          final index = entry.key;
          final market = entry.value;

          return Padding(
            padding: EdgeInsets.only(
              bottom: index == targetMarkets.length - 1 ? 0 : 18,
            ),
            child: _MarketSegment(
              index: index + 1,
              market: market,
            ),
          );
        }).toList(),
      ),
    );
  }
}

class _MarketSegment extends StatelessWidget {
  final int index;
  final TargetMarket market;

  const _MarketSegment({
    required this.index,
    required this.market,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Container(
              width: 26,
              height: 26,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: AppColors.primaryLight,
                shape: BoxShape.circle,
              ),
              child: Text(
                '$index',
                style: AppTextStyle.caption.copyWith(
                  color: AppColors.primary,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            const SizedBox(width: 8),
            Text(
              'Segmen Market $index',
              style: AppTextStyle.cardTitle,
            ),
          ],
        ),

        const SizedBox(height: 10),

        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            _InsightChip(
              icon: Icons.person_outline,
              label: market.gender,
            ),
            _InsightChip(
              icon: Icons.cake_outlined,
              label: market.usia,
            ),
            _InsightChip(
              icon: Icons.location_on_outlined,
              label: market.location,
            ),
          ],
        ),

        const SizedBox(height: 12),

        Text(
          'Perilaku Konsumen',
          style: AppTextStyle.caption.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 8),

        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: market.behaviour.map((item) {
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
    );
  }
}

class _InsightChip extends StatelessWidget {
  final IconData icon;
  final String label;

  const _InsightChip({
    required this.icon,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 10,
        vertical: 6,
      ),
      decoration: BoxDecoration(
        color: AppColors.background,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            icon,
            size: 16,
            color: AppColors.textSecondary,
          ),
          const SizedBox(width: 6),
          Text(
            label,
            style: AppTextStyle.bodySmall,
          ),
        ],
      ),
    );
  }
}
