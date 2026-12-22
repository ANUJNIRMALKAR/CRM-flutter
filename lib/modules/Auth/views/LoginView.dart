import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import '../../../widgets/DeskUi.dart';
import '../../../themes/colors.dart';
import '../../../global/Validator/Validators.dart';
import '../controllers/AuthController.dart';
import '../routes/AuthRoutes.dart';
import 'widgets/TermsWebViewModal.dart';

class LoginView extends StatefulWidget {
  final int initialTab;
  const LoginView({super.key, this.initialTab = 0});

  @override
  State<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> {
  late int _tabIndex;

  @override
  void initState() {
    super.initState();
    _tabIndex = widget.initialTab.clamp(0, 1);
  }

  void _switchTab(int idx) {
    if (_tabIndex == idx) return;
    FocusScope.of(context).unfocus();
    setState(() => _tabIndex = idx);
  }

  @override
  Widget build(BuildContext context) {
    final controller = Get.isRegistered<AuthController>()
        ? Get.find<AuthController>()
        : Get.put(AuthController(), permanent: true);

    final isRegister = _tabIndex == 1;

    return Scaffold(
      backgroundColor: AppColors.primaryDark,
      body: GestureDetector(
        onTap: () => FocusScope.of(context).unfocus(),
        child: Column(
          children: [
            // 1. Curved Obsidian Emerald Split-Header
            Container(
              width: double.infinity,
              decoration: const BoxDecoration(
                gradient: AppColors.headerGradient,
              ),
              child: SafeArea(
                bottom: false,
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(22, 18, 22, 18),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Container(
                            width: 56,
                            height: 56,
                            padding: const EdgeInsets.all(3),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(14),
                              border: Border.all(
                                  color: AppColors.goldBright, width: 1.8),
                            ),
                            child: Image.asset(
                              'assets/system/logo_icon.png',
                              fit: BoxFit.contain,
                            ),
                          ),
                          const SizedBox(width: 14),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'NM RESEARCH PARTNER',
                                  style: deskText.copyWith(
                                    fontSize: 15,
                                    fontWeight: FontWeight.w800,
                                    color: Colors.white,
                                    letterSpacing: 0.6,
                                  ),
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  isRegister
                                      ? 'PRIVATE LIMITED · ONBOARDING'
                                      : 'PRIVATE LIMITED · CLIENT PORTAL',
                                  style: deskText.copyWith(
                                    fontSize: 9.5,
                                    fontWeight: FontWeight.w700,
                                    color: AppColors.goldBright,
                                    letterSpacing: 1.2,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      AnimatedSwitcher(
                        duration: const Duration(milliseconds: 220),
                        child: Align(
                          key: ValueKey<int>(_tabIndex),
                          alignment: Alignment.centerLeft,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                isRegister
                                    ? 'Open your client account.'
                                    : 'Sign in to your trading desk.',
                                style: deskText.copyWith(
                                  fontSize: 21,
                                  fontWeight: FontWeight.w700,
                                  color: Colors.white,
                                  letterSpacing: -0.3,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                isRegister
                                    ? 'Paperless 2-minute onboarding compliant with SEBI norms.'
                                    : 'Real-time market communications & regulatory portal.',
                                style: deskText.copyWith(
                                  fontSize: 12,
                                  color: Colors.white.withValues(alpha: 0.78),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 10),
                      const DeskCometWave(
                        color: AppColors.goldBright,
                        height: 20,
                      ),
                    ],
                  ),
                ),
              ),
            ),

            // 2. Overlapping Rounded White Form Sheet
            Expanded(
              child: Container(
                width: double.infinity,
                decoration: const BoxDecoration(
                  color: AppColors.scaffoldBackground,
                  borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
                ),
                clipBehavior: Clip.antiAlias,
                child: SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  padding: const EdgeInsets.fromLTRB(22, 22, 22, 34),
                  child: Center(
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 520),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          DeskSegmentedTabs(
                            labels: const ['Sign In', 'Create Account'],
                            icons: const [
                              Icons.login_rounded,
                              Icons.person_add_alt_1_rounded,
                            ],
                            selectedIndex: _tabIndex,
                            onChanged: _switchTab,
                          ),
                          const SizedBox(height: 20),

                          AnimatedSwitcher(
                            duration: const Duration(milliseconds: 240),
                            switchInCurve: Curves.easeOutCubic,
                            switchOutCurve: Curves.easeInCubic,
                            transitionBuilder: (child, anim) => FadeTransition(
                              opacity: anim,
                              child: SlideTransition(
                                position: Tween<Offset>(
                                  begin: const Offset(0.03, 0),
                                  end: Offset.zero,
                                ).animate(anim),
                                child: child,
                              ),
                            ),
                            child: KeyedSubtree(
                              key: ValueKey<int>(_tabIndex),
                              child: isRegister
                                  ? _buildRegisterCard(context, controller)
                                  : _buildLoginCard(context, controller),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLoginCard(BuildContext context, AuthController controller) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(22),
            border: Border.all(color: AppColors.brandGoldBorder, width: 1.25),
            boxShadow: AppColors.cardShadow,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const DeskLabel('Email address'),
              DeskAnimatedInput(
                controller: controller.loginEmailController,
                child: TextFormField(
                  controller: controller.loginEmailController,
                  keyboardType: TextInputType.emailAddress,
                  textInputAction: TextInputAction.next,
                  autofillHints: const [AutofillHints.email],
                  autovalidateMode: AutovalidateMode.onUserInteraction,
                  validator: Validators.email,
                  style: deskText,
                  decoration: deskInputDecoration(
                    hintText: 'name@example.com',
                    prefixIcon: const Icon(Icons.mail_outline_rounded,
                        size: 20, color: AppColors.textSecondary),
                  ),
                ),
              ),
              const SizedBox(height: 16),

              const DeskLabel('Password'),
              Obx(() => DeskAnimatedInput(
                    controller: controller.loginPasswordController,
                    showCheckBadge: false,
                    child: TextFormField(
                      controller: controller.loginPasswordController,
                      obscureText: controller.isLoginPasswordHidden.value,
                      textInputAction: TextInputAction.done,
                      autofillHints: const [AutofillHints.password],
                      autovalidateMode: AutovalidateMode.onUserInteraction,
                      validator: Validators.password,
                      onFieldSubmitted: (_) {
                        if (!controller.isLoginLoading.value) {
                          controller.submitLogin();
                        }
                      },
                      style: deskText,
                      decoration: deskInputDecoration(
                        hintText: 'Enter your password',
                        prefixIcon: const Icon(Icons.key_outlined,
                            size: 20, color: AppColors.textSecondary),
                        suffixIcon: IconButton(
                          icon: Icon(
                            controller.isLoginPasswordHidden.value
                                ? Icons.visibility_off_outlined
                                : Icons.visibility_outlined,
                            color: AppColors.textSecondary,
                            size: 19,
                          ),
                          onPressed: () {
                            controller.isLoginPasswordHidden.toggle();
                          },
                        ),
                      ),
                    ),
                  )),

              Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: () {
                    if (controller.loginEmailController.text.trim().isNotEmpty) {
                      controller.forgotEmailController.text =
                          controller.loginEmailController.text.trim();
                    }
                    controller.forgotEmailSent.value = false;
                    Get.toNamed(AuthRoutes.forgotPassword);
                  },
                  style: TextButton.styleFrom(
                    foregroundColor: AppColors.primary,
                    minimumSize: const Size(0, 42),
                    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  ),
                  child: const Text(
                    'Forgot password?',
                    style: TextStyle(
                      fontFamily: 'DeskSans',
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 10),

              Obx(() => DeskButton(
                    label: 'Sign In to Desk',
                    goldBorder: true,
                    loading: controller.isLoginLoading.value,
                    onPressed: controller.isLoginLoading.value
                        ? null
                        : controller.submitLogin,
                  )),
            ],
          ),
        ),
        const SizedBox(height: 16),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: AppColors.brandGoldBorder, width: 1.0),
          ),
          child: FittedBox(
            fit: BoxFit.scaleDown,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _buildMicroTrust(Icons.lock_rounded, '256-Bit SSL'),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  child: Container(
                      width: 1, height: 14, color: AppColors.borderLight),
                ),
                _buildMicroTrust(Icons.shield_outlined, 'SEBI Regulated'),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  child: Container(
                      width: 1, height: 14, color: AppColors.borderLight),
                ),
                _buildMicroTrust(Icons.bolt_rounded, 'Instant Desk'),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildRegisterCard(BuildContext context, AuthController controller) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: AppColors.brandGoldBorder, width: 1.25),
        boxShadow: AppColors.cardShadow,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const DeskLabel('Full legal name'),
          DeskAnimatedInput(
            controller: controller.nameController,
            child: TextFormField(
              controller: controller.nameController,
              textCapitalization: TextCapitalization.words,
              textInputAction: TextInputAction.next,
              autovalidateMode: AutovalidateMode.onUserInteraction,
              validator: (v) => Validators.name(v, 'Full name'),
              style: deskText,
              decoration: deskInputDecoration(
                hintText: 'As per PAN / Aadhaar',
                prefixIcon: const Icon(Icons.person_outline_rounded,
                    size: 20, color: AppColors.textSecondary),
              ),
            ),
          ),
          const SizedBox(height: 15),

          const DeskLabel('Email address'),
          DeskAnimatedInput(
            controller: controller.emailController,
            child: TextFormField(
              controller: controller.emailController,
              keyboardType: TextInputType.emailAddress,
              textInputAction: TextInputAction.next,
              autovalidateMode: AutovalidateMode.onUserInteraction,
              validator: Validators.email,
              style: deskText,
              decoration: deskInputDecoration(
                hintText: 'name@example.com',
                prefixIcon: const Icon(Icons.mail_outline_rounded,
                    size: 20, color: AppColors.textSecondary),
              ),
            ),
          ),
          const SizedBox(height: 15),

          const DeskLabel('Mobile number · +91'),
          DeskAnimatedInput(
            controller: controller.phoneController,
            child: TextFormField(
              controller: controller.phoneController,
              keyboardType: TextInputType.phone,
              textInputAction: TextInputAction.next,
              inputFormatters: [
                FilteringTextInputFormatter.digitsOnly,
                LengthLimitingTextInputFormatter(10),
              ],
              autovalidateMode: AutovalidateMode.onUserInteraction,
              validator: Validators.phone,
              style: deskText,
              decoration: deskInputDecoration(
                hintText: '10-digit mobile number',
                prefixIcon: const Icon(Icons.phone_android_rounded,
                    size: 20, color: AppColors.textSecondary),
              ),
            ),
          ),
          const SizedBox(height: 15),

          const DeskLabel('Password'),
          Obx(() => DeskAnimatedInput(
                controller: controller.passwordController,
                showCheckBadge: false,
                child: TextFormField(
                  controller: controller.passwordController,
                  obscureText: controller.isPasswordHidden.value,
                  textInputAction: TextInputAction.next,
                  autovalidateMode: AutovalidateMode.onUserInteraction,
                  validator: Validators.password,
                  style: deskText,
                  decoration: deskInputDecoration(
                    hintText: 'Minimum 8 characters',
                    prefixIcon: const Icon(Icons.lock_outline_rounded,
                        size: 20, color: AppColors.textSecondary),
                    suffixIcon: IconButton(
                      icon: Icon(
                        controller.isPasswordHidden.value
                            ? Icons.visibility_off_outlined
                            : Icons.visibility_outlined,
                        color: AppColors.textSecondary,
                        size: 19,
                      ),
                      onPressed: () {
                        controller.isPasswordHidden.toggle();
                      },
                    ),
                  ),
                ),
              )),
          const SizedBox(height: 15),

          const DeskLabel('Confirm password'),
          Obx(() => DeskAnimatedInput(
                controller: controller.confirmPasswordController,
                showCheckBadge: false,
                child: TextFormField(
                  controller: controller.confirmPasswordController,
                  obscureText: controller.isConfirmPasswordHidden.value,
                  textInputAction: TextInputAction.done,
                  autovalidateMode: AutovalidateMode.onUserInteraction,
                  validator: (v) => Validators.confirmPassword(
                      v, controller.passwordController.text),
                  style: deskText,
                  decoration: deskInputDecoration(
                    hintText: 'Re-enter password',
                    prefixIcon: const Icon(Icons.verified_user_outlined,
                        size: 20, color: AppColors.textSecondary),
                    suffixIcon: IconButton(
                      icon: Icon(
                        controller.isConfirmPasswordHidden.value
                            ? Icons.visibility_off_outlined
                            : Icons.visibility_outlined,
                        color: AppColors.textSecondary,
                        size: 19,
                      ),
                      onPressed: () {
                        controller.isConfirmPasswordHidden.toggle();
                      },
                    ),
                  ),
                ),
              )),
          const SizedBox(height: 16),

          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            decoration: BoxDecoration(
              color: AppColors.scaffoldBackground,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: AppColors.brandGoldBorder, width: 1.0),
            ),
            child: Obx(() => Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Checkbox(
                      value: controller.agreeToTerms.value,
                      activeColor: AppColors.primary,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(4),
                      ),
                      materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                      onChanged: (val) {
                        controller.agreeToTerms.value = val ?? true;
                      },
                    ),
                    const SizedBox(width: 6),
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.only(top: 2),
                        child: RichText(
                          text: TextSpan(
                            style: const TextStyle(
                              fontFamily: 'DeskSans',
                              fontSize: 12,
                              color: AppColors.textSecondary,
                              height: 1.45,
                            ),
                            children: [
                              const TextSpan(text: 'I agree to the '),
                              TextSpan(
                                text: 'NM Research Partner Terms & Conditions',
                                style: const TextStyle(
                                  fontFamily: 'DeskSans',
                                  color: AppColors.primary,
                                  fontWeight: FontWeight.w600,
                                  decoration: TextDecoration.underline,
                                ),
                                recognizer: TapGestureRecognizer()
                                  ..onTap = () {
                                    TermsWebViewModal.show(context);
                                  },
                              ),
                              const TextSpan(
                                text:
                                    ' and accept SEBI regulatory compliance guidelines.',
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                )),
          ),
          const SizedBox(height: 18),

          Obx(() => DeskButton(
                label: 'Complete Free Registration',
                goldBorder: true,
                loading: controller.isRegisterLoading.value,
                onPressed: controller.isRegisterLoading.value
                    ? null
                    : controller.register,
              )),
        ],
      ),
    );
  }

  Widget _buildMicroTrust(IconData icon, String label) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 14, color: AppColors.brandGold),
        const SizedBox(width: 5),
        Text(
          label,
          style: deskText.copyWith(
            fontSize: 11.5,
            fontWeight: FontWeight.w600,
            color: AppColors.textSecondary,
          ),
        ),
      ],
    );
  }
}
