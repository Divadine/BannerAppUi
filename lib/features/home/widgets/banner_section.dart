import 'package:banner_app/features/home/models/banner_model.dart';
import 'package:banner_app/features/home/widgets/section%20header.dart';
import 'package:flutter/material.dart';
import 'banner_item_card.dart';

class BannerSection extends StatelessWidget {
  const BannerSection({
    super.key,
    required this.title,
    required this.items,
    required this.onSeeAll,
    required this.onItemTap,
  });

  final String title;
  final List<BannerModel> items;
  final VoidCallback onSeeAll;
  final ValueChanged<BannerModel> onItemTap;

  @override
  Widget build(BuildContext context) {
    if (items.isEmpty) return const SizedBox.shrink();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: SectionHeader(title: title, onSeeAll: onSeeAll),
        ),
        const SizedBox(height: 14),
        SizedBox(
          height: 205,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: items.length,
            separatorBuilder: (context, index) => const SizedBox(width: 14),
            itemBuilder: (context, index) {
              final item = items[index];
              return BannerItemCard(item: item, onTap: () => onItemTap(item));
            },
          ),
        ),
      ],
    );
  }
}