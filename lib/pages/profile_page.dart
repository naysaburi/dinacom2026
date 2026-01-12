import 'package:dinacom2026/components/appbar_component.dart';
import 'package:dinacom2026/routes/routes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:dinacom2026/utils/colors.dart';
import 'package:dinacom2026/utils/apptextstyle.dart';
import 'package:dinacom2026/components/form/app_text_field.dart';
import 'package:dinacom2026/components/button/app_primary_button.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    final usernameController = TextEditingController(text: 'firdausn');
    final emailController = TextEditingController(text: 'firdaus@email.com');

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBarComponent(
        leftIcon: Icons.menu,
        rightIcon: Icons.notifications_none_rounded,
        onLeftTap: () {},
        onRightTap: () {},
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(16, 20, 16, 30),
        child: Column(
          children: [
            Center(
              child: Stack(
                children: [
                  CircleAvatar(
                    radius: 52,
                    backgroundColor: AppColors.divider,
                    backgroundImage: NetworkImage('https://i.pravatar.cc/300'),
                  ),
                  Positioned(
                    bottom: 0,
                    right: 0,
                    child: GestureDetector(
                      onTap: () {
                        // pick image
                      },
                      child: Container(
                        padding: const EdgeInsets.all(6),
                        decoration: BoxDecoration(
                          color: AppColors.primary,
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.camera_alt_outlined,
                          size: 18,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppColors.card,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.shadow,
                    blurRadius: 6,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Informasi Akun', style: AppTextStyle.subheading),
                  const SizedBox(height: 16),

                  AppTextField(
                    controller: usernameController,
                    hint: 'Username',
                    prefixIcon: const Icon(Icons.person_outline),
                  ),

                  const SizedBox(height: 14),

                  AppTextField(
                    controller: emailController,
                    hint: 'Email',
                    keyboardType: TextInputType.emailAddress,
                    prefixIcon: const Icon(Icons.email_outlined),
                  ),

                  const SizedBox(height: 20),

                  AppPrimaryButton(
                    label: 'Simpan Perubahan',
                    onPressed: () {
                      // update profile
                    },
                  ),
                ],
              ),
            ),

            const SizedBox(height: 30),

            SizedBox(
              width: double.infinity,
              height: 48,
              child: OutlinedButton(
                onPressed: () {
                  Get.offAllNamed(AppRoutes.login);
                },
                style: OutlinedButton.styleFrom(
                  side: BorderSide(color: AppColors.error),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: Text(
                  'Keluar',
                  style: AppTextStyle.body.copyWith(
                    color: AppColors.error,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
