import 'package:flutter/material.dart';
import 'analysis_section_card.dart';
import 'package:dinacom2026/utils/apptextstyle.dart';
import 'package:dinacom2026/utils/colors.dart';

class SwotSection extends StatelessWidget {
  final String s;
  final String w;
  final String o;
  final String t;

  const SwotSection({
    super.key,
    required this.s,
    required this.w,
    required this.o,
    required this.t,
  });

  @override
  Widget build(BuildContext context) {
    return AnalysisSectionCard(
      title: 'SWOT Analysis',
      icon: Icons.grid_view_rounded,
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: _SwotBox(
                  title: 'Strength',
                  value: s,
                  icon: Icons.trending_up_rounded,
                  accent: AppColors.primary,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _SwotBox(
                  title: 'Weakness',
                  value: w,
                  icon: Icons.trending_down_rounded,
                  accent: AppColors.textSecondary,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                child: _SwotBox(
                  title: 'Opportunity',
                  value: o,
                  icon: Icons.lightbulb_outline,
                  accent: AppColors.primary,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _SwotBox(
                  title: 'Threat',
                  value: t,
                  icon: Icons.warning_amber_rounded,
                  accent: AppColors.textSecondary,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _SwotBox extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;
  final Color accent;

  const _SwotBox({
    required this.title,
    required this.value,
    required this.icon,
    required this.accent,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// HEADER
          Row(
            children: [
              Icon(
                icon,
                size: 16,
                color: accent,
              ),
              const SizedBox(width: 6),
              Text(
                title,
                style: AppTextStyle.caption.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),

          Text(
            value,
            style: AppTextStyle.bodySmall,
            maxLines: 4,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}
