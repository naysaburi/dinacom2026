import 'package:flutter/material.dart';
import 'package:dinacom2026/utils/colors.dart';
import 'package:dinacom2026/utils/apptextstyle.dart';

class SaveResultButton extends StatelessWidget {
  final VoidCallback onPressed;
  final bool isDisabled;

  const SaveResultButton({
    super.key,
    required this.onPressed,
    this.isDisabled = false,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 50,
      child: ElevatedButton(
        onPressed: isDisabled ? null : onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: isDisabled
              ? AppColors.primary.withOpacity(0.4)
              : AppColors.primary.withOpacity(0.9),
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
        ),
        child: Text(
          'Simpan Hasil Analisa',
          style: AppTextStyle.cardTitle.copyWith(
            color: AppColors.textOnPrimary,
          ),
        ),
      ),
    );
  }
}
