import '../../../widgets/DeskUi.dart';
import '../../../themes/colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

import '../controllers/OtpController.dart';

class OtpPage extends StatefulWidget {
  const OtpPage({super.key});

  @override
  State<OtpPage> createState() => _OtpPageState();
}

class _OtpPageState extends State<OtpPage> {
  static const Color primaryBlue = AppColors.primary;
  static const Color deepNavy = AppColors.textHeading;

  late final OtpController controller;
  final FocusNode _otpFocus = FocusNode();

  @override
  void initState() {
    super.initState();
    controller = Get.find<OtpController>();
  }

  @override
  void dispose() {
    _otpFocus.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Scaffold(
      appBar: DeskAppBar(group: 'Authentication', onBack: () => deskPop(context)),
      body: DeskBody(children: [
        DeskFadeSlideIn(
          delay: const Duration(milliseconds: 40),
          child: DeskHero(
              title: 'Verify your number.',
              subtitle:
                  'Enter the 4-digit code sent to ${controller.maskedPhone}.'),
        ),
        const SizedBox(height: 36),
        DeskFadeSlideIn(
          delay: const Duration(milliseconds: 110),
          child: Obx(() => _otpBoxes(controller.otpValue.value)),
        ),
        const SizedBox(height: 32),
        DeskFadeSlideIn(
          delay: const Duration(milliseconds: 170),
          child: Obx(() => DeskButton(
              label: 'Verify OTP',
              positive: true,
              icon: Icons.verified_user_rounded,
              loading: controller.isVerifying.value,
              onPressed:
                  controller.isVerifying.value ? null : controller.verifyOtp)),
        ),
        const SizedBox(height: 20),
        Obx(() => controller.canResend.value
            ? DeskButton(
                label: 'Generate OTP Again',
                secondary: true,
                loading: controller.isResending.value,
                onPressed:
                    controller.isResending.value ? null : controller.resendOtp)
            : Center(
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                  decoration: BoxDecoration(
                    color: AppColors.goldLight,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: AppColors.goldBorder),
                  ),
                  child: Text(
                    'Generate again in 00:${controller.secondsRemaining.value.toString().padLeft(2, '0')}',
                    style: deskText.copyWith(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: AppColors.goldDark,
                    ),
                  ),
                ),
              )),
      ]));
  Widget _otpBoxes(String otp) {
    return GestureDetector(
      onTap: _otpFocus.requestFocus,
      child: Stack(
        children: [
          Row(
            children: List.generate(4, (index) {
              final digit = index < otp.length ? otp[index] : '';
              final isActive = index == otp.length && otp.length < 4;
              final isFilled = digit.isNotEmpty;

              return Expanded(
                child: DeskFlipIn(
                  horizontal: true,
                  delay: Duration(milliseconds: 70 * index),
                  child: AnimatedScale(
                    scale: isFilled ? 1.04 : 1.0,
                    duration: const Duration(milliseconds: 180),
                    curve: Curves.easeOutBack,
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 180),
                      curve: Curves.easeOutCubic,
                      height: 66,
                      margin: EdgeInsets.only(right: index == 3 ? 0 : 12),
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: isFilled
                            ? AppColors.primaryLight
                            : isActive
                                ? AppColors.goldLight.withValues(alpha: 0.45)
                                : AppColors.surfaceElevated,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                          color: isActive
                              ? AppColors.gold
                              : isFilled
                                  ? AppColors.primary
                                  : AppColors.border,
                          width: isActive || isFilled ? 1.8 : 1.1,
                        ),
                        boxShadow: isActive ? AppColors.cardShadow : null,
                      ),
                      child: Text(
                        digit,
                        style: const TextStyle(
                          fontFamily: 'DeskSans',
                          color: AppColors.primary,
                          fontSize: 24,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ),
                ),
              );
            }),
          ),
          Positioned.fill(
            child: Opacity(
              opacity: 0,
              child: TextField(
                controller: controller.otpController,
                focusNode: _otpFocus,
                keyboardType: TextInputType.number,
                inputFormatters: [
                  FilteringTextInputFormatter.digitsOnly,
                  LengthLimitingTextInputFormatter(4),
                ],
                onChanged: controller.updateOtp,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
