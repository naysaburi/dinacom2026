import 'package:flutter/material.dart';
import 'package:dinacom2026/utils/colors.dart';
import 'package:dinacom2026/utils/apptextstyle.dart';

class ProductImageInput extends StatelessWidget {
  final VoidCallback onTap;
  final ImageProvider? image;

  const ProductImageInput({
    super.key,
    required this.onTap,
    this.image,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Gambar Produk', style: AppTextStyle.cardTitle),
        const SizedBox(height: 6),
        GestureDetector(
          onTap: onTap,
          child: Container(
            height: 160,
            width: double.infinity,
            decoration: BoxDecoration(
              color: AppColors.card,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: AppColors.border),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.02),
                  blurRadius: 1,
                  offset: const Offset(0.6, 0.6),
                ),
              ],
              image: image != null
                  ? DecorationImage(
                image: image!,
                fit: BoxFit.cover,
              )
                  : null,
            ),
            child: image == null
                ? Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.add_photo_alternate_outlined,
                  size: 36,
                  color: AppColors.textSecondary,
                ),
                const SizedBox(height: 8),
                Text(
                  'Tambah Gambar Produk',
                  style: AppTextStyle.bodySmall,
                ),
              ],
            )
                : null,
          ),
        ),
      ],
    );
  }
}
