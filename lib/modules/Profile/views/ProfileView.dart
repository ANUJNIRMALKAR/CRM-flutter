import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import '../../../widgets/DeskUi.dart';
import '../../../themes/colors.dart';
import '../../Kyc/routes/KycRoutes.dart';
import '../../Mitc/routes/MitcRoutes.dart';
import '../../Invoice/routes/InvoiceRoutes.dart';
import '../controllers/ProfileController.dart';

class ProfileView extends StatelessWidget {
  const ProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.isRegistered<ProfileController>()
        ? Get.find<ProfileController>()
        : Get.put(ProfileController());

    return Scaffold(
      backgroundColor: AppColors.scaffoldBackground,
      appBar: DeskAppBar(
        group: 'Profile',
        onBack: () => deskPop(context),
        actions: [
          IconButton(
            tooltip: 'Refresh Profile',
            icon: const Icon(Icons.refresh_rounded, color: AppColors.primary),
            onPressed: controller.loadProfile,
          ),
        ],
      ),
      body: GestureDetector(
        onTap: () => FocusScope.of(context).unfocus(),
        child: DeskBody(
          onRefresh: controller.loadProfile,
          children: [
            // 1. Sky-Blue Executive Profile Banner
            DeskFadeSlideIn(
              delay: const Duration(milliseconds: 40),
              child: Container(
                padding: const EdgeInsets.all(22),
                decoration: BoxDecoration(
                  gradient: AppColors.headerGradient,
                  borderRadius: BorderRadius.circular(26),
                  boxShadow: AppColors.elevatedShadow,
                ),
                child: Column(
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        // Avatar with Camera Overlay
                        GestureDetector(
                          onTap: controller.isUploadingAvatar.value
                              ? null
                              : controller.pickAndUploadAvatar,
                          child: Stack(
                            clipBehavior: Clip.none,
                            children: [
                              Obx(() {
                                final name = controller.clientName.value;
                                final url = controller.profileImageUrl.value;
                                return Container(
                                  width: 74,
                                  height: 74,
                                  clipBehavior: Clip.antiAlias,
                                  decoration: BoxDecoration(
                                    color: AppColors.surface,
                                    shape: BoxShape.circle,
                                    border: Border.all(
                                      color: AppColors.textWhite,
                                      width: 2.5,
                                    ),
                                    boxShadow: [
                                      BoxShadow(
                                        color: Colors.black
                                            .withValues(alpha: 0.14),
                                        blurRadius: 12,
                                        offset: const Offset(0, 4),
                                      ),
                                    ],
                                  ),
                                  child: controller.isUploadingAvatar.value
                                      ? const Center(
                                          child: SizedBox(
                                            width: 24,
                                            height: 24,
                                            child: CircularProgressIndicator(
                                              strokeWidth: 2.5,
                                              color: AppColors.primary,
                                            ),
                                          ),
                                        )
                                      : url != null && url.isNotEmpty
                                          ? Image.network(
                                              url,
                                              fit: BoxFit.cover,
                                              errorBuilder: (_, __, ___) =>
                                                  _buildAvatarInitial(name),
                                            )
                                          : _buildAvatarInitial(name),
                                );
                              }),
                              Positioned(
                                bottom: 0,
                                right: 0,
                                child: Container(
                                  width: 26,
                                  height: 26,
                                  decoration: BoxDecoration(
                                    color: AppColors.primaryDark,
                                    shape: BoxShape.circle,
                                    border: Border.all(
                                        color: AppColors.textWhite, width: 2),
                                  ),
                                  child: const Icon(
                                    Icons.camera_alt_rounded,
                                    size: 13,
                                    color: AppColors.textWhite,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 16),

                        // Name, Email, Copyable Account ID
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Obx(() => Text(
                                    controller.clientName.value.isNotEmpty
                                        ? controller.clientName.value
                                        : 'Client User',
                                    style: deskText.copyWith(
                                      fontSize: 19,
                                      fontWeight: FontWeight.w800,
                                      color: AppColors.textWhite,
                                      letterSpacing: -0.3,
                                    ),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  )),
                              const SizedBox(height: 3),
                              Obx(() => Text(
                                    controller.clientEmail.value,
                                    style: deskText.copyWith(
                                      fontSize: 12.5,
                                      color: AppColors.textWhite
                                          .withValues(alpha: 0.9),
                                    ),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  )),
                              const SizedBox(height: 9),

                              // Copyable Account ID Pill
                              Obx(() {
                                final accId = controller.accountId.value;
                                return InkWell(
                                  onTap: () {
                                    if (accId.isNotEmpty) {
                                      Clipboard.setData(
                                          ClipboardData(text: accId));
                                      Get.snackbar(
                                        'Copied',
                                        'Account ID copied to clipboard',
                                        snackPosition: SnackPosition.BOTTOM,
                                        duration: const Duration(seconds: 2),
                                        margin: const EdgeInsets.all(16),
                                        borderRadius: 10,
                                        backgroundColor: AppColors.primaryDark,
                                        colorText: Colors.white,
                                      );
                                    }
                                  },
                                  borderRadius: BorderRadius.circular(8),
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 10, vertical: 4.5),
                                    decoration: BoxDecoration(
                                      color: AppColors.textWhite
                                          .withValues(alpha: 0.22),
                                      borderRadius: BorderRadius.circular(8),
                                      border: Border.all(
                                        color: AppColors.textWhite
                                            .withValues(alpha: 0.35),
                                      ),
                                    ),
                                    child: Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Text(
                                          accId,
                                          style: deskText.copyWith(
                                            fontSize: 11,
                                            fontWeight: FontWeight.w700,
                                            color: AppColors.textWhite,
                                          ),
                                        ),
                                        const SizedBox(width: 6),
                                        const Icon(
                                          Icons.copy_rounded,
                                          size: 12,
                                          color: AppColors.textWhite,
                                        ),
                                      ],
                                    ),
                                  ),
                                );
                              }),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    Divider(
                      height: 1,
                      color: AppColors.textWhite.withValues(alpha: 0.25),
                    ),
                    const SizedBox(height: 14),

                    // KYC & Regulatory Badges Row
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Obx(() => _buildKycBadge(controller.kycStatus.value)),
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 10, vertical: 5),
                          decoration: BoxDecoration(
                            color: AppColors.textWhite.withValues(alpha: 0.22),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: const Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(Icons.shield_rounded,
                                  size: 12, color: AppColors.textWhite),
                              SizedBox(width: 5),
                              Text(
                                'SEBI Reg. Client',
                                style: TextStyle(
                                  fontFamily: 'DeskSans',
                                  fontSize: 10.5,
                                  fontWeight: FontWeight.w700,
                                  color: AppColors.textWhite,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 18),

            // 2. Quick Compliance & Records Strip
            DeskFadeSlideIn(
              delay: const Duration(milliseconds: 90),
              child: DeskCard(
                padding:
                    const EdgeInsets.symmetric(horizontal: 14, vertical: 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding:
                          const EdgeInsets.only(left: 4, right: 4, bottom: 12),
                      child: Text(
                        'COMPLIANCE & RECORDS',
                        style: deskText.copyWith(
                          fontSize: 10.5,
                          fontWeight: FontWeight.w800,
                          color: AppColors.textSecondary,
                          letterSpacing: 0.6,
                        ),
                      ),
                    ),
                    Row(
                      children: [
                        Expanded(
                          child: _buildServiceTile(
                            icon: Icons.assignment_ind_outlined,
                            label: 'KYC Record',
                            status: 'Identity',
                            onTap: () => Get.toNamed(KycRoutes.kycIndex),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: _buildServiceTile(
                            icon: Icons.article_outlined,
                            label: 'MITC Terms',
                            status: 'Agreement',
                            onTap: () => Get.toNamed(MitcRoutes.mitc),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: _buildServiceTile(
                            icon: Icons.receipt_long_outlined,
                            label: 'Invoices',
                            status: 'Billing',
                            onTap: () => Get.toNamed(InvoiceRoutes.invoiceIndex),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 18),

            // 3. Personal Information Card
            DeskFadeSlideIn(
              delay: const Duration(milliseconds: 140),
              child: DeskCard(
                padding: const EdgeInsets.all(22),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const DeskCardHeader(
                      title: 'Personal Information',
                      subtitle:
                          'Legal details as registered with PAN and Aadhaar',
                      icon: Icons.badge_outlined,
                      iconColor: AppColors.primary,
                      iconBgColor: AppColors.primaryLight,
                    ),
                    const SizedBox(height: 18),
                    const Divider(height: 1, color: AppColors.borderLight),
                    const SizedBox(height: 18),
                    const DeskLabel('Legal full name · Editable'),
                    TextFormField(
                      controller: controller.nameEditController,
                      keyboardType: TextInputType.name,
                      textCapitalization: TextCapitalization.words,
                      textInputAction: TextInputAction.next,
                      style: deskText,
                      decoration: _buildInputDecor(
                        hint: 'Enter your full name',
                        prefixIcon: Icons.person_outline_rounded,
                      ),
                    ),
                    const SizedBox(height: 16),
                    const DeskLabel('Registered email · Locked'),
                    TextFormField(
                      controller: controller.emailEditController,
                      enabled: false,
                      style: deskText,
                      decoration: _buildInputDecor(
                        hint: 'Email address',
                        prefixIcon: Icons.mail_outline_rounded,
                        enabled: false,
                        suffixIcon: const Tooltip(
                          message:
                              'Email is linked to SEBI compliance and cannot be edited.',
                          child: Icon(Icons.lock_rounded,
                              size: 18, color: AppColors.textMuted),
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    const DeskLabel('Phone number · Editable'),
                    TextFormField(
                      controller: controller.phoneEditController,
                      keyboardType: TextInputType.phone,
                      textInputAction: TextInputAction.done,
                      style: deskText,
                      decoration: _buildInputDecor(
                        hint: '10-digit mobile number',
                        prefixIcon: Icons.phone_outlined,
                      ),
                    ),
                    const SizedBox(height: 20),
                    Obx(() => DeskButton(
                          label: 'Save Profile Changes',
                          loading: controller.isUpdatingProfileInfo.value,
                          onPressed: controller.isUpdatingProfileInfo.value
                              ? null
                              : controller.updateProfileDetails,
                        )),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 18),

            // 4. Security & Password Card
            DeskFadeSlideIn(
              delay: const Duration(milliseconds: 190),
              child: DeskCard(
                padding: const EdgeInsets.all(22),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const DeskCardHeader(
                      title: 'Security & Password',
                      subtitle: 'Change or update your portal password',
                      icon: Icons.lock_outline_rounded,
                      iconColor: AppColors.primary,
                      iconBgColor: AppColors.primaryLight,
                    ),
                    const SizedBox(height: 18),
                    const Divider(height: 1, color: AppColors.borderLight),
                    const SizedBox(height: 18),
                    const DeskLabel('New password'),
                    Obx(() => TextFormField(
                          controller: controller.newPasswordController,
                          obscureText: controller.isNewPasswordHidden.value,
                          textInputAction: TextInputAction.next,
                          onChanged: (_) {
                            if (controller.newPasswordError.value != null) {
                              controller.newPasswordError.value = null;
                            }
                          },
                          style: deskText,
                          decoration: _buildPasswordDecor(
                            hint: 'Minimum 6 characters',
                            prefixIcon: Icons.lock_outline_rounded,
                            isHidden: controller.isNewPasswordHidden.value,
                            errorText: controller.newPasswordError.value,
                            onToggle: () =>
                                controller.isNewPasswordHidden.toggle(),
                          ),
                        )),
                    const SizedBox(height: 16),
                    const DeskLabel('Confirm new password'),
                    Obx(() => TextFormField(
                          controller: controller.confirmNewPasswordController,
                          obscureText:
                              controller.isConfirmNewPasswordHidden.value,
                          textInputAction: TextInputAction.done,
                          onChanged: (_) {
                            if (controller.confirmPasswordError.value != null) {
                              controller.confirmPasswordError.value = null;
                            }
                          },
                          onFieldSubmitted: (_) {
                            if (!controller.isUpdatingPassword.value) {
                              controller.updatePassword();
                            }
                          },
                          style: deskText,
                          decoration: _buildPasswordDecor(
                            hint: 'Repeat new password',
                            prefixIcon: Icons.lock_reset_rounded,
                            isHidden:
                                controller.isConfirmNewPasswordHidden.value,
                            errorText: controller.confirmPasswordError.value,
                            onToggle: () =>
                                controller.isConfirmNewPasswordHidden.toggle(),
                          ),
                        )),
                    const SizedBox(height: 14),
                    Row(
                      children: [
                        const Icon(Icons.info_outline_rounded,
                            size: 14, color: AppColors.textSecondary),
                        const SizedBox(width: 6),
                        Text(
                          'Minimum 6 characters with mixed characters',
                          style: deskText.copyWith(
                            fontSize: 11,
                            color: AppColors.textSecondary,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 18),
                    Obx(() => DeskButton(
                          label: 'Update Password',
                          loading: controller.isUpdatingPassword.value,
                          onPressed: controller.isUpdatingPassword.value
                              ? null
                              : controller.updatePassword,
                        )),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 18),

            // 5. App Info Card
            DeskCard(
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
              child: Row(
                children: [
                  Container(
                    width: 40,
                    height: 40,
                    padding: const EdgeInsets.all(6),
                    decoration: BoxDecoration(
                      color: AppColors.primaryLight,
                      borderRadius: BorderRadius.circular(11),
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
                          'CRM Client Portal',
                          style: deskText.copyWith(
                            fontSize: 13,
                            fontWeight: FontWeight.w700,
                            color: AppColors.textHeading,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          'SEBI Reg. INH000009843 · v2.4.0',
                          style: deskText.copyWith(
                            fontSize: 11,
                            color: AppColors.textSecondary,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  static Widget _buildServiceTile({
    required IconData icon,
    required String label,
    required String status,
    required VoidCallback onTap,
  }) {
    return DeskAnimatedPress(
      onTap: onTap,
      pressedScale: 0.96,
      child: Material(
        color: AppColors.surfaceElevated,
        borderRadius: BorderRadius.circular(14),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(14),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 12),
            child: Column(
              children: [
                Container(
                  width: 38,
                  height: 38,
                  decoration: BoxDecoration(
                    color: AppColors.surface,
                    borderRadius: BorderRadius.circular(11),
                    border: Border.all(color: AppColors.border, width: 1.1),
                  ),
                  child: Icon(icon, size: 19, color: AppColors.primary),
                ),
                const SizedBox(height: 8),
                FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text(
                    label,
                    style: deskText.copyWith(
                      fontSize: 11.5,
                      fontWeight: FontWeight.w700,
                      color: AppColors.textHeading,
                    ),
                    maxLines: 1,
                  ),
                ),
                const SizedBox(height: 2),
                FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text(
                    status,
                    style: deskText.copyWith(
                      fontSize: 9.5,
                      color: AppColors.textSecondary,
                    ),
                    maxLines: 1,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildAvatarInitial(String name) {
    final initial = name.trim().isNotEmpty ? name.trim()[0].toUpperCase() : 'C';
    return Center(
      child: Text(
        initial,
        style: deskText.copyWith(
          fontSize: 28,
          fontWeight: FontWeight.w800,
          color: AppColors.primary,
        ),
      ),
    );
  }

  Widget _buildKycBadge(String status) {
    final clean = status.toLowerCase();
    Color bg;
    Color fg;
    IconData icon;
    String text;

    if (clean == 'verified' || clean == 'approved') {
      bg = AppColors.successBg;
      fg = AppColors.success;
      icon = Icons.verified_rounded;
      text = 'KYC VERIFIED';
    } else if (clean == 'rejected' || clean == 'declined') {
      bg = AppColors.errorBg;
      fg = AppColors.error;
      icon = Icons.cancel_outlined;
      text = 'KYC REJECTED';
    } else {
      bg = AppColors.warningBg;
      fg = AppColors.warning;
      icon = Icons.pending_actions_rounded;
      text = 'KYC PENDING';
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: fg.withValues(alpha: 0.25)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 12, color: fg),
          const SizedBox(width: 4),
          Text(
            text,
            style: TextStyle(
              fontFamily: 'DeskSans',
              fontSize: 10.5,
              fontWeight: FontWeight.w700,
              color: fg,
              letterSpacing: 0.2,
            ),
          ),
        ],
      ),
    );
  }

  InputDecoration _buildInputDecor({
    required String hint,
    required IconData prefixIcon,
    bool enabled = true,
    Widget? suffixIcon,
  }) {
    return deskInputDecoration(
      hintText: hint,
      enabled: enabled,
      prefixIcon: Icon(prefixIcon, size: 20, color: AppColors.textSecondary),
      suffixIcon: suffixIcon,
    );
  }

  InputDecoration _buildPasswordDecor({
    required String hint,
    required IconData prefixIcon,
    required bool isHidden,
    required VoidCallback onToggle,
    String? errorText,
  }) {
    return deskInputDecoration(
      hintText: hint,
      errorText: errorText,
      prefixIcon: Icon(prefixIcon, size: 20, color: AppColors.textSecondary),
      suffixIcon: IconButton(
        icon: Icon(
          isHidden ? Icons.visibility_off_outlined : Icons.visibility_outlined,
          color: AppColors.textSecondary,
          size: 19,
        ),
        onPressed: onToggle,
      ),
    );
  }
}
