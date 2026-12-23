import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../widgets/DeskUi.dart';
import '../../../themes/colors.dart';
import '../../../global/Validator/Validators.dart';
import '../controllers/AuthController.dart';
import '../routes/AuthRoutes.dart';

class ForgotPasswordView extends StatelessWidget {
  const ForgotPasswordView({super.key});
  @override
  Widget build(BuildContext context) {
    final controller = Get.isRegistered<AuthController>()
        ? Get.find<AuthController>()
        : Get.put(AuthController());
    return Scaffold(
        appBar: DeskAppBar(
            group: 'Authentication',
            onBack: () {
              controller.resetForgotState();
              deskPop(context);
            }),
        body: Obx(() => DeskBody(
            children: controller.forgotEmailSent.value
                ? [
                    const DeskHero(title: 'Check your email.'),
                    const SizedBox(height: 25),
                    DeskNote(
                        title: 'Reset link dispatched',
                        color: AppColors.success,
                        icon: Icons.check_rounded,
                        description:
                            'If this email is registered, follow the link in your inbox to configure a new password.\n${controller.lastForgotEmail.value}'),
                    const SizedBox(height: 18),
                    DeskButton(
                        label: 'Back to Sign In',
                        onPressed: () {
                          controller.resetForgotState();
                          Get.offAllNamed(AuthRoutes.login);
                        }),
                    const SizedBox(height: 20),
                    DeskButton(
                        label: 'Resend link',
                        secondary: true,
                        loading: controller.isForgotLoading.value,
                        onPressed: controller.isForgotLoading.value
                            ? null
                            : controller.sendForgotPassword),
                  ]
                : [
                    DeskFadeSlideIn(
                      delay: const Duration(milliseconds: 50),
                      child: Container(
                        padding: const EdgeInsets.fromLTRB(22, 20, 22, 22),
                        decoration: BoxDecoration(
                          gradient: AppColors.headerGradient,
                          borderRadius: BorderRadius.circular(24),
                          boxShadow: AppColors.elevatedShadow,
                        ),
                        clipBehavior: Clip.antiAlias,
                        child: DeskShimmerSweep(
                          child: Stack(
                          children: [
                            const Positioned(
                              top: -30,
                              right: -20,
                              child: DeskFloatingOrb(
                                size: 120,
                                color: Color(0x3DE05A47),
                                driftY: 8,
                              ),
                            ),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                DeskFloatingWidget(
                                  distance: 3,
                                  child: Container(
                                    width: 40,
                                    height: 40,
                                    decoration: BoxDecoration(
                                      color: AppColors.textWhite.withValues(alpha: 0.16),
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    child: const Icon(Icons.lock_reset_rounded,
                                        color: AppColors.textWhite, size: 22),
                                  ),
                                ),
                                const SizedBox(height: 14),
                                Text(
                                  'Let’s get you back.',
                                  style: deskText.copyWith(
                                    fontSize: 22,
                                    fontWeight: FontWeight.w700,
                                    color: AppColors.textWhite,
                                    letterSpacing: -0.4,
                                  ),
                                ),
                                const SizedBox(height: 6),
                                Text(
                                  'Enter your registered email to receive a reset link.',
                                  style: deskText.copyWith(
                                    fontSize: 12.5,
                                    color: AppColors.textWhite.withValues(alpha: 0.82),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 22),
                    DeskFadeSlideIn(
                      delay: const Duration(milliseconds: 170),
                      child: DeskCard(
                        padding: const EdgeInsets.all(22),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            const DeskCardHeader(
                              title: 'Password Recovery',
                              subtitle:
                                  'We will send a secure reset link to your inbox',
                              icon: Icons.mark_email_read_outlined,
                              iconColor: AppColors.primary,
                              iconBgColor: AppColors.primaryLight,
                            ),
                            const SizedBox(height: 18),
                            const Divider(
                                height: 1, color: AppColors.borderLight),
                            const SizedBox(height: 18),
                            const DeskLabel('Registered email'),
                            DeskAnimatedInput(
                              controller: controller.forgotEmailController,
                              child: TextFormField(
                                  controller: controller.forgotEmailController,
                                  keyboardType: TextInputType.emailAddress,
                                  autovalidateMode:
                                      AutovalidateMode.onUserInteraction,
                                  validator: Validators.email,
                                  style: deskText,
                                  decoration: deskInputDecoration(
                                    hintText: 'name@example.com',
                                    prefixIcon: const Icon(
                                        Icons.mail_outline_rounded,
                                        size: 20,
                                        color: AppColors.textSecondary),
                                  )),
                            ),
                            const SizedBox(height: 18),
                            DeskButton(
                                label: 'Send Reset Link',
                                goldBorder: true,
                                loading: controller.isForgotLoading.value,
                                onPressed: controller.isForgotLoading.value
                                    ? null
                                    : controller.sendForgotPassword),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                    DeskFadeSlideIn(
                      delay: const Duration(milliseconds: 230),
                      child: DeskRow(
                          title: 'Remember your password?',
                          subtitle: 'Sign In',
                          onTap: () {
                            controller.resetForgotState();
                            deskPop(context);
                          }),
                    ),
                  ])));
  }
}
