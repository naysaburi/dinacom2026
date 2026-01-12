import 'dart:async';
import 'package:dinacom2026/routes/routes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:dinacom2026/utils/colors.dart';
import 'package:dinacom2026/utils/apptextstyle.dart';
import 'package:dinacom2026/components/button/app_primary_button.dart';
import 'package:dinacom2026/components/form/otp_input_field.dart';

class VerificationPage extends StatefulWidget {
  const VerificationPage({super.key});

  @override
  State<VerificationPage> createState() => _VerificationPageState();
}

class _VerificationPageState extends State<VerificationPage> {
  static const int _initialSeconds = 60;
  int _secondsLeft = _initialSeconds;
  Timer? _timer;

  String otpCode = '';
  bool isLoading = false;

  @override
  void initState() {
    super.initState();
    _startCountdown();
  }

  void _startCountdown() {
    _secondsLeft = _initialSeconds;
    _timer?.cancel();

    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_secondsLeft == 0) {
        timer.cancel();
      } else {
        setState(() {
          _secondsLeft--;
        });
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 40),

              Text(
                'Verifikasi Akun',
                style: AppTextStyle.heading,
              ),
              const SizedBox(height: 8),
              Text(
                'Masukkan kode verifikasi yang dikirim ke email Anda',
                style: AppTextStyle.bodySmall,
              ),

              const SizedBox(height: 40),

              OtpInputField(
                length: 6,
                onChanged: (otp) {
                  setState(() {
                    otpCode = otp;
                  });
                },
              ),

              const SizedBox(height: 24),

              Center(
                child: _secondsLeft > 0
                    ? Text(
                  'Kirim ulang kode dalam $_secondsLeft detik',
                  style: AppTextStyle.caption,
                )
                    : GestureDetector(
                  onTap: () {
                    _startCountdown();
                  },
                  child: Text(
                    'Kirim ulang kode',
                    style: AppTextStyle.caption.copyWith(
                      color: AppColors.primary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 40),

              AppPrimaryButton(
                label: 'Verifikasi',
                isLoading: isLoading,
                onPressed: otpCode.length == 6
                    ? () {
                  Get.offAllNamed(AppRoutes.login);
                }
                    : null,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
