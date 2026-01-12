import 'package:dinacom2026/routes/routes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:dinacom2026/utils/colors.dart';
import 'package:dinacom2026/utils/apptextstyle.dart';
import 'package:dinacom2026/components/form/app_text_field.dart';
import 'package:dinacom2026/components/button/app_primary_button.dart';
import 'package:dinacom2026/components/button/social_login_button.dart';

class RegisterPage extends StatelessWidget {
  RegisterPage({super.key});

  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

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
              const SizedBox(height: 50),

              Text(
                'Buat Akun Baru',
                style: AppTextStyle.heading,
              ),
              const SizedBox(height: 8),
              Text(
                'Daftar untuk mulai menggunakan aplikasi',
                style: AppTextStyle.bodySmall,
              ),

              const SizedBox(height: 36),

              AppTextField(
                controller: nameController,
                hint: 'Nama Lengkap',
                prefixIcon: const Icon(Icons.person_outline),
              ),

              const SizedBox(height: 16),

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

              const SizedBox(height: 16),

              AppTextField(
                controller: confirmPasswordController,
                hint: 'Konfirmasi Password',
                obscureText: true,
                prefixIcon: const Icon(Icons.lock_outline),
              ),

              const SizedBox(height: 24),

              Obx(() => AppPrimaryButton(
                label: 'Daftar',
                isLoading: isLoading.value,
                onPressed: () {
                  Get.toNamed(AppRoutes.verification);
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
                },
              ),

              const SizedBox(height: 40),

              Center(
                child: GestureDetector(
                  onTap: () {
                    Get.back();
                  },
                  child: RichText(
                    text: TextSpan(
                      style: AppTextStyle.bodySmall,
                      children: [
                        const TextSpan(text: 'Sudah punya akun? '),
                        TextSpan(
                          text: 'Masuk',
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
