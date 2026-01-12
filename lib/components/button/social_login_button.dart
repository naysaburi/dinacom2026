import 'package:flutter/material.dart';
import 'package:dinacom2026/utils/colors.dart';
import 'package:dinacom2026/utils/apptextstyle.dart';

class SocialLoginButton extends StatelessWidget {
  final VoidCallback onPressed;
  final bool isLoading;

  const SocialLoginButton({
    super.key,
    required this.onPressed,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: isLoading ? null : onPressed,
      child: Container(
        height: 48,
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: AppColors.border),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              'assets/icons/google.png',
              width: 20,
              height: 20,
            ),  

            const SizedBox(width: 12),

            Text(
              'Masuk dengan Google',
              style: AppTextStyle.body.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),

            if (isLoading) ...[
              const SizedBox(width: 12),
              SizedBox(
                width: 16,
                height: 16,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  color: AppColors.primary,
                ),
              )
            ]
          ],
        ),
      ),
    );
  }
}
