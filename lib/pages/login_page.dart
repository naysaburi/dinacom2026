import 'package:dinacom2026/routes/routes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:dinacom2026/utils/colors.dart';
import 'package:dinacom2026/utils/apptextstyle.dart';
import 'package:dinacom2026/components/form/app_text_field.dart';
import 'package:dinacom2026/components/button/app_primary_button.dart';
import 'package:dinacom2026/components/button/social_login_button.dart';

class LoginPage extends StatelessWidget {
  LoginPage({super.key});

  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  final isLoading = false.obs;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 60),

              Text(
                'Selamat Datang',
                style: AppTextStyle.heading,
              ),
              const SizedBox(height: 8),
              Text(
                'Masuk untuk melanjutkan ke akun Anda',
                style: AppTextStyle.bodySmall,
              ),

              const SizedBox(height: 40),

              AppTextField(
                controller: emailController,
                hint: 'Email',
                keyboardType: TextInputType.emailAddress,
                prefixIcon: const Icon(Icons.email_outlined),
              ),

              const SizedBox(height: 16),

              AppTextField(
                controller: passwordController,
                hint: 'Password',
                obscureText: true,
                prefixIcon: const Icon(Icons.lock_outline),
              ),

              const SizedBox(height: 12),

              Align(
                alignment: Alignment.centerRight,
                child: GestureDetector(
                  onTap: () {
                  },
                  child: Text(
                    'Lupa password?',
                    style: AppTextStyle.caption.copyWith(
                      color: AppColors.primary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 24),

              Obx(() => AppPrimaryButton(
                label: 'Masuk',
                isLoading: isLoading.value,
                onPressed: () {
                  Get.toNamed(AppRoutes.bottomnav);
                },
              )),

              const SizedBox(height: 24),

              Row(
                children: [
                  Expanded(child: Divider(color: AppColors.divider)),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    child: Text(
                      'atau',
                      style: AppTextStyle.caption,
                    ),
                  ),
                  Expanded(child: Divider(color: AppColors.divider)),
                ],
              ),

              const SizedBox(height: 24),

              SocialLoginButton(
                onPressed: () {
                  // controller.loginWithGoogle();
                },
              ),

              const SizedBox(height: 40),

              Center(
                child: GestureDetector(
                  onTap: () {
                    Get.toNamed(AppRoutes.register);
                  },
                  child: RichText(
                    text: TextSpan(
                      style: AppTextStyle.bodySmall,
                      children: [
                        const TextSpan(text: 'Belum punya akun? '),
                        TextSpan(
                          text: 'Daftar',
                          style: AppTextStyle.bodySmall.copyWith(
                            color: AppColors.primary,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }
}
