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
  late bool _isRegister;

  @override
  void initState() {
    super.initState();
    _isRegister = widget.initialTab == 1;
  }

  void _toggleMode() {
    FocusScope.of(context).unfocus();
    setState(() => _isRegister = !_isRegister);
  }

  @override
  Widget build(BuildContext context) {
    final controller = Get.isRegistered<AuthController>()
        ? Get.find<AuthController>()
        : Get.put(AuthController(), permanent: true);

    return Scaffold(
      backgroundColor: const Color(0xFF4B93EC),
      body: GestureDetector(
        onTap: () => FocusScope.of(context).unfocus(),
        child: Stack(
          children: [
            // Full-bleed Sky-Blue Airy Gradient matching reference image
            Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Color(0xFF3B82F6),
                    Color(0xFF60A5FA),
                    Color(0xFFBFDBFE),
                    Color(0xFFEAF3FD),
                  ],
                  stops: [0.0, 0.35, 0.72, 1.0],
                ),
              ),
            ),
            Positioned.fill(
              child: IgnorePointer(
                child: CustomPaint(
                  painter: _AuthDiagonalPainter(),
                ),
              ),
            ),

            SafeArea(
              child: Center(
                child: SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  padding: const EdgeInsets.fromLTRB(22, 20, 22, 32),
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 480),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        // Top Compact Brand Header
                        Row(
                          children: [
                            Container(
                              width: 46,
                              height: 46,
                              padding: const EdgeInsets.all(6),
                              decoration: BoxDecoration(
                                color: AppColors.surface,
                                borderRadius: BorderRadius.circular(14),
                                border: Border.all(
                                  color: AppColors.brandGold,
                                  width: 1.5,
                                ),
                              ),
                              child: Image.asset(
                                'assets/system/logo_icon.png',
                                fit: BoxFit.contain,
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'CRM',
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: deskText.copyWith(
                                      fontSize: 13.5,
                                      fontWeight: FontWeight.w800,
                                      color: AppColors.textWhite,
                                      letterSpacing: 0.6,
                                    ),
                                  ),
                                  Text(
                                    _isRegister
                                        ? 'CLIENT ONBOARDING'
                                        : 'CLIENT PORTAL',
                                    style: deskText.copyWith(
                                      fontSize: 9.5,
                                      fontWeight: FontWeight.w700,
                                      color: AppColors.textWhite
                                          .withValues(alpha: 0.9),
                                      letterSpacing: 1.4,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 26),

                        // Editorial Headline (no tab bar)
                        AnimatedSwitcher(
                          duration: const Duration(milliseconds: 240),
                          child: Align(
                            key: ValueKey<bool>(_isRegister),
                            alignment: Alignment.centerLeft,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  _isRegister
                                      ? 'Open your\nadvisory account.'
                                      : 'Welcome back\nto your desk.',
                                  style: deskText.copyWith(
                                    fontSize: 28,
                                    fontWeight: FontWeight.w800,
                                    color: AppColors.textWhite,
                                    height: 1.18,
                                    letterSpacing: -0.5,
                                  ),
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  _isRegister
                                      ? '2-minute paperless onboarding compliant with SEBI norms.'
                                      : 'Sign in for market research calls & compliance updates.',
                                  style: deskText.copyWith(
                                    fontSize: 13,
                                    color: AppColors.textWhite
                                        .withValues(alpha: 0.78),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),

                        const SizedBox(height: 24),

                        // Floating Alabaster Cream Auth Card
                        AnimatedSwitcher(
                          duration: const Duration(milliseconds: 280),
                          switchInCurve: Curves.easeOutCubic,
                          switchOutCurve: Curves.easeInCubic,
                          transitionBuilder: (child, anim) => FadeTransition(
                            opacity: anim,
                            child: SlideTransition(
                              position: Tween<Offset>(
                                begin: const Offset(0, 0.04),
                                end: Offset.zero,
                              ).animate(anim),
                              child: child,
                            ),
                          ),
                          child: KeyedSubtree(
                            key: ValueKey<bool>(_isRegister),
                            child: _isRegister
                                ? _buildRegisterCard(context, controller)
                                : _buildLoginCard(context, controller),
                          ),
                        ),

                        const SizedBox(height: 18),

                        // Unique Bottom Mode Switcher Card (replaces old segmented tabs)
                        Material(
                          color: AppColors.surface,
                          borderRadius: BorderRadius.circular(18),
                          child: InkWell(
                            onTap: _toggleMode,
                            borderRadius: BorderRadius.circular(18),
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 18, vertical: 15),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(18),
                                border: Border.all(
                                  color: AppColors.border,
                                ),
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Flexible(
                                    child: Text(
                                      _isRegister
                                          ? 'Already have an account? '
                                          : 'New to CRM? ',
                                      style: deskText.copyWith(
                                        fontSize: 13,
                                        color: AppColors.textSecondary,
                                      ),
                                    ),
                                  ),
                                  Text(
                                    _isRegister ? 'Sign In' : 'Create Account',
                                    style: deskText.copyWith(
                                      fontSize: 13.5,
                                      fontWeight: FontWeight.w800,
                                      color: AppColors.primaryDark,
                                    ),
                                  ),
                                  const SizedBox(width: 6),
                                  const Icon(
                                    Icons.arrow_forward_rounded,
                                    size: 16,
                                    color: AppColors.primaryDark,
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ],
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
          padding: const EdgeInsets.all(22),
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(26),
            border: Border.all(color: AppColors.border, width: 1.2),
            boxShadow: AppColors.elevatedShadow,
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
                      fontWeight: FontWeight.w700,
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
              const SizedBox(height: 16),

              // Compact Trust Footer inside card
              FittedBox(
                fit: BoxFit.scaleDown,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    _buildMicroTrust(Icons.lock_rounded, '256-Bit SSL'),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 10),
                      child: Container(
                          width: 1, height: 14, color: AppColors.border),
                    ),
                    _buildMicroTrust(Icons.shield_outlined, 'SEBI Regulated'),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 10),
                      child: Container(
                          width: 1, height: 14, color: AppColors.border),
                    ),
                    _buildMicroTrust(Icons.bolt_rounded, 'Instant Desk'),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildRegisterCard(BuildContext context, AuthController controller) {
    return Container(
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(26),
        border: Border.all(color: AppColors.border, width: 1.2),
        boxShadow: AppColors.elevatedShadow,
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
          const SizedBox(height: 14),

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
          const SizedBox(height: 14),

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
          const SizedBox(height: 14),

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
          const SizedBox(height: 14),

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
              border: Border.all(color: AppColors.border, width: 1.0),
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
                                text: 'CRM Terms & Conditions',
                                style: const TextStyle(
                                  fontFamily: 'DeskSans',
                                  color: AppColors.primary,
                                  fontWeight: FontWeight.w700,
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

class _AuthDiagonalPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = AppColors.brandGold.withValues(alpha: 0.08)
      ..style = PaintingStyle.fill;

    final path = Path()
      ..moveTo(size.width * 0.42, 0)
      ..lineTo(size.width, 0)
      ..lineTo(size.width, size.height * 0.34)
      ..close();
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
