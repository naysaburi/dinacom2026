import 'package:flutter/material.dart';
import 'package:dinacom2026/models/ai_analysis/ai_analysis_response.dart';
import 'analysis_section_card.dart';
import 'package:dinacom2026/utils/apptextstyle.dart';
import 'package:dinacom2026/utils/colors.dart';

class MarketingStrategySection extends StatelessWidget {
  final MarketingStrategy strategy;

  const MarketingStrategySection({
    super.key,
    required this.strategy,
  });

  @override
  Widget build(BuildContext context) {
    final pricing = strategy.pricing;
    final sales = strategy.salesChannel;
    final content = strategy.contentMarketing;

    return AnalysisSectionCard(
      title: 'Strategi Marketing',
      icon: Icons.campaign_rounded,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: AppColors.primaryLight.withOpacity(0.6),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(Icons.auto_awesome, size: 20, color: AppColors.primary),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    'Strategi ini disusun AI untuk menyeimbangkan konversi, margin, dan pertumbuhan brand.',
                    style: AppTextStyle.bodySmall.copyWith(
                      color: AppColors.primary,
                      height: 1.4,
                    ),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 24),

          _Header('Strategi Harga'),

          const SizedBox(height: 10),

          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppColors.card,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: AppColors.border),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  pricing.rentangHarga,
                  style: AppTextStyle.heading.copyWith(
                    color: AppColors.primary,
                  ),
                ),
                const SizedBox(height: 10),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: pricing.strategiHarga
                      .map((e) => _SoftChip(e))
                      .toList(),
                ),
                const SizedBox(height: 10),
                Text(
                  pricing.catatan,
                  style: AppTextStyle.bodySmall.copyWith(
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 26),

          _Header('Channel Penjualan'),

          const SizedBox(height: 12),

          _ChannelCard(
            title: 'Online',
            icon: Icons.public,
            channels: sales.online,
          ),

          const SizedBox(height: 14),

          _ChannelCard(
            title: 'Offline',
            icon: Icons.store_mall_directory_outlined,
            channels: sales.offline,
          ),

          const SizedBox(height: 26),

          _Header('Content Marketing'),

          const SizedBox(height: 12),

          _ContentList(
            title: 'Ide Konten',
            icon: Icons.lightbulb_outline,
            items: content.ideContent,
          ),

          const SizedBox(height: 16),

          _ContentList(
            title: 'Copywriting',
            icon: Icons.edit_note_rounded,
            items: content.copywriting,
          ),
        ],
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  final String text;
  const _SectionTitle(this.text);

  @override
  Widget build(BuildContext context) {
    return Text(text, style: AppTextStyle.cardTitle);
  }
}

class _SubTitle extends StatelessWidget {
  final String text;
  const _SubTitle(this.text);

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: AppTextStyle.caption.copyWith(fontWeight: FontWeight.w600),
    );
  }
}

class _HighlightBox extends StatelessWidget {
  final Widget child;
  const _HighlightBox({required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.border),
      ),
      child: child,
    );
  }
}

class _Chip extends StatelessWidget {
  final String text;
  const _Chip(this.text);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: AppColors.background,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.border),
      ),
      child: Text(text, style: AppTextStyle.bodySmall),
    );
  }
}

class _ChannelGroup extends StatelessWidget {
  final String title;
  final IconData icon;
  final List<Channel> channels;

  const _ChannelGroup({
    required this.title,
    required this.icon,
    required this.channels,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(icon, size: 18, color: AppColors.primary),
            const SizedBox(width: 6),
            Text(title, style: AppTextStyle.caption),
          ],
        ),
        const SizedBox(height: 6),
        Column(
          children: channels.map((channel) {
            return Container(
              width: double.infinity,
              margin: const EdgeInsets.only(bottom: 8),
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: AppColors.card,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: AppColors.border),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    channel.platform,
                    style: AppTextStyle.body.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: channel.fokus.map((f) {
                      return _Chip(f);
                    }).toList(),
                  ),
                ],
              ),
            );
          }).toList(),
        ),
      ],
    );
  }
}

class _BulletList extends StatelessWidget {
  final List<String> items;
  const _BulletList(this.items);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: items.map((item) {
        return Padding(
          padding: const EdgeInsets.only(bottom: 6),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('•  '),
              Expanded(
                child: Text(
                  item,
                  style: AppTextStyle.bodySmall,
                ),
              ),
            ],
          ),
        );
      }).toList(),
    );
  }
}

class _Header extends StatelessWidget {
  final String text;
  const _Header(this.text);

  @override
  Widget build(BuildContext context) {
    return Text(text, style: AppTextStyle.cardTitle);
  }
}

class _SoftChip extends StatelessWidget {
  final String text;
  const _SoftChip(this.text);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
      decoration: BoxDecoration(
        color: AppColors.background,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: AppColors.border),
      ),
      child: Text(text, style: AppTextStyle.bodySmall),
    );
  }
}

class _ChannelCard extends StatelessWidget {
  final String title;
  final IconData icon;
  final List<Channel> channels;

  const _ChannelCard({
    required this.title,
    required this.icon,
    required this.channels,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, size: 18, color: AppColors.primary),
              const SizedBox(width: 6),
              Text(title, style: AppTextStyle.caption),
            ],
          ),
          const SizedBox(height: 10),
          ...channels.map(
                (c) => Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    c.platform,
                    style: AppTextStyle.body.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Wrap(
                    spacing: 6,
                    runSpacing: 6,
                    children: c.fokus.map((f) => _SoftChip(f)).toList(),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ContentList extends StatelessWidget {
  final String title;
  final IconData icon;
  final List<String> items;

  const _ContentList({
    required this.title,
    required this.icon,
    required this.items,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, size: 18, color: AppColors.primary),
              const SizedBox(width: 6),
              Text(title, style: AppTextStyle.caption),
            ],
          ),
          const SizedBox(height: 10),
          ...items.map(
                (item) => Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(
                    Icons.check_circle_outline,
                    size: 16,
                    color: AppColors.textSecondary,
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      item,
                      style: AppTextStyle.bodySmall,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

