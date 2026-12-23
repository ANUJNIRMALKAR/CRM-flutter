import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import '../../../themes/colors.dart';
import '../../../widgets/DeskUi.dart';
import '../controllers/LoginController.dart';

class LoginIndex extends StatelessWidget {
  const LoginIndex({super.key});
  @override
  Widget build(BuildContext context) {
    final controller = Get.find<LoginController>();
    return Scaffold(
        appBar: const DeskAppBar(group: 'Authentication'),
        body: DeskBody(children: [
          const DeskFadeSlideIn(
            delay: Duration(milliseconds: 40),
            child: DeskHero(
                title: 'Welcome to your desk.',
                subtitle: 'Secure mobile sign in to access your advisory portal.'),
          ),
          const SizedBox(height: 24),
          DeskFlipIn(
            delay: const Duration(milliseconds: 110),
            child: DeskLiquidGoldBorder(
              borderRadius: 20,
              child: Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: AppColors.elevatedShadow,
                ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(
                    children: [
                      DeskIconBadge.gold(
                        icon: Icons.phone_android_rounded,
                        size: 38,
                        iconSize: 19,
                      ),
                      const SizedBox(width: 12),
                      const Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Mobile Verification',
                              style: TextStyle(
                                fontFamily: 'DeskSans',
                                fontSize: 14,
                                fontWeight: FontWeight.w700,
                                color: AppColors.textHeading,
                              ),
                            ),
                            SizedBox(height: 2),
                            Text(
                              'We will send a 4-digit OTP via SMS',
                              style: TextStyle(
                                fontFamily: 'DeskSans',
                                fontSize: 11.5,
                                color: AppColors.textSecondary,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 18),
                  const DeskLabel('Mobile number · +91'),
                  DeskAnimatedInput(
                    controller: controller.phoneController,
                    child: TextField(
                        controller: controller.phoneController,
                        keyboardType: TextInputType.phone,
                        textInputAction: TextInputAction.done,
                        autofillHints: const [
                          AutofillHints.telephoneNumberNational,
                        ],
                        inputFormatters: [
                          FilteringTextInputFormatter.digitsOnly,
                          LengthLimitingTextInputFormatter(10),
                        ],
                        onSubmitted: (_) => controller.sendOtp(),
                        style: deskText.copyWith(
                          fontSize: 15.5,
                          fontWeight: FontWeight.w600,
                          letterSpacing: 0.4,
                        ),
                        decoration: deskInputDecoration(
                            hintText: '10-digit mobile number')),
                  ),
                ],
              ),
            ),
            ),
          ),
          const SizedBox(height: 22),
          DeskFadeSlideIn(
            delay: const Duration(milliseconds: 180),
            child: Obx(() => DeskButton(
                label: 'Send OTP',
                icon: Icons.arrow_forward_rounded,
                goldBorder: true,
                loading: controller.isSending.value,
                onPressed:
                    controller.isSending.value ? null : controller.sendOtp)),
          ),
        ]));
  }
}
