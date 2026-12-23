import '../../../widgets/DeskUi.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../themes/colors.dart';
import '../../Profile/controllers/ProfileController.dart';
import '../../Profile/routes/ProfileRoutes.dart';
import '../../Kyc/routes/KycRoutes.dart';
import '../../Mitc/routes/MitcRoutes.dart';
import '../../Mitc/controllers/MitcController.dart';
import '../../Invoice/routes/InvoiceRoutes.dart';
import '../../MainNav/controllers/MainNavController.dart';
import '../../Notification/views/NotificationView.dart';

/// Restores all original settings options cleanly with no mock category grids.
class SettingView extends StatelessWidget {
  const SettingView({super.key});

  @override
  Widget build(BuildContext context) {
    final profileController = Get.isRegistered<ProfileController>()
        ? Get.find<ProfileController>()
        : Get.put(ProfileController());

    final mainNavController = Get.isRegistered<MainNavController>()
        ? Get.find<MainNavController>()
        : Get.put(MainNavController());

    final mitcController = Get.isRegistered<MitcController>()
        ? Get.find<MitcController>()
        : Get.put(MitcController());

    // Refresh KYC status when Settings opens so stale cached states never linger
    WidgetsBinding.instance.addPostFrameCallback((_) {
      mainNavController.syncKycStatus();
    });

    return Scaffold(
      backgroundColor: AppColors.scaffoldBackground,
      appBar: DeskAppBar(
        group: 'Account',
        onBack: () {
          if (Navigator.of(context).canPop()) {
            deskPop(context);
          } else {
            mainNavController.changeTab(0);
          }
        },
      ),
      body: SafeArea(
        child: DeskRibbonBackdrop(
          child: RefreshIndicator(
          onRefresh: () async {
            await profileController.loadProfile();
            await mainNavController.syncUserAndKyc();
            await mitcController.loadMitcProfile();
          },
          color: AppColors.primary,
          child: LayoutBuilder(
            builder: (context, constraints) {
              final isWide = constraints.maxWidth > 700;
              final hPadding = isWide ? 32.0 : 24.0;

              return SingleChildScrollView(
                physics: const AlwaysScrollableScrollPhysics(
                  parent: BouncingScrollPhysics(),
                ),
                child: Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 860),
                    child: Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: hPadding,
                        vertical: 22,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          const DeskHero(
                              title: 'Your workspace.',
                              subtitle:
                                  'Account information & compliance records.'),
                          const SizedBox(height: 24),
                          // 1. Executive Gradient User Banner Card
                          Obx(() {
                            final name = profileController
                                        .clientName.value.isNotEmpty &&
                                    profileController.clientName.value !=
                                        'Loading...'
                                ? profileController.clientName.value
                                : (mainNavController.currentUser.value?.name ??
                                    'Client User');
                            final initial = name.trim().isNotEmpty
                                ? name.trim()[0].toUpperCase()
                                : 'C';
                            return DeskFadeSlideIn(
                              delay: const Duration(milliseconds: 40),
                              child: Desk3DTiltCard(
                                borderRadius: 22,
                                child: DeskLiquidGoldBorder(
                                  borderRadius: 22,
                                  child: Container(
                                    margin: const EdgeInsets.only(bottom: 18),
                                    decoration: BoxDecoration(
                                      gradient: AppColors.headerGradient,
                                      borderRadius: BorderRadius.circular(22),
                                      boxShadow: AppColors.elevatedShadow,
                                    ),
                                clipBehavior: Clip.antiAlias,
                                child: DeskShimmerSweep(
                                  child: Stack(
                                  children: [
                                    const Positioned(
                                      top: -28,
                                      right: -20,
                                      child: DeskFloatingOrb(
                                        size: 120,
                                        color: Color(0x3D34D399),
                                        driftY: 8,
                                      ),
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.all(20),
                                      child: Row(
                                        children: [
                                          Container(
                                            width: 50,
                                            height: 50,
                                            decoration: BoxDecoration(
                                              color: Colors.white
                                                  .withValues(alpha: 0.16),
                                              shape: BoxShape.circle,
                                              border: Border.all(
                                                color: AppColors.goldBright,
                                                width: 2.0,
                                              ),
                                            ),
                                            child: Center(
                                              child: Text(
                                                initial,
                                                style: deskText.copyWith(
                                                  fontSize: 20,
                                                  fontWeight: FontWeight.w700,
                                                  color: AppColors.surface,
                                                ),
                                              ),
                                            ),
                                          ),
                                          const SizedBox(width: 14),
                                          Expanded(
                                            child: Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Text(
                                                  name,
                                                  style: deskText.copyWith(
                                                    fontSize: 17,
                                                    fontWeight: FontWeight.w700,
                                                    color: AppColors.surface,
                                                  ),
                                                  maxLines: 1,
                                                  overflow:
                                                      TextOverflow.ellipsis,
                                                ),
                                                const SizedBox(height: 4),
                                                Text(
                                                  'Client ID: ${profileController.accountId.value} · KYC: ${deskStatusLabel(mainNavController.kycStatus.value)}',
                                                  style: deskText.copyWith(
                                                    fontSize: 11.5,
                                                    color: Colors.white
                                                        .withValues(alpha: 0.8),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                                ),
                              ),
                            ),
                            ),
                            );
                          }),

                          // Section Label
                          const DeskSection('Quick Access Bento'),

                          // 2x2 Bento Shortcut Grid
                          Row(
                            children: [
                              Expanded(
                                child: _buildBentoSettingTile(
                                  icon: Icons.person_outline_rounded,
                                  title: 'Profile',
                                  subtitle: 'Identity & Security',
                                  onTap: () => Get.toNamed(ProfileRoutes.profile),
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Obx(() {
                                  final status = mainNavController.kycStatus.value
                                      .trim()
                                      .toLowerCase();
                                  String badgeText = 'Not Submitted';
                                  Color badgeColor = AppColors.textSecondary;
                                  Color badgeBg = AppColors.surfaceSecondary;
                                  if (status == 'verified' ||
                                      status == 'approved' ||
                                      status == 'completed') {
                                    badgeText = 'Verified';
                                    badgeColor = AppColors.success;
                                    badgeBg = AppColors.successBg;
                                  } else if (status == 'pending' ||
                                      status == 'under_review' ||
                                      status == 'submitted') {
                                    badgeText = 'Under Review';
                                    badgeColor = AppColors.warning;
                                    badgeBg = AppColors.warningBg;
                                  } else if (status == 'rejected' ||
                                      status == 'declined' ||
                                      status == 'action_required') {
                                    badgeText = 'Rejected';
                                    badgeColor = AppColors.error;
                                    badgeBg = AppColors.errorBg;
                                  }
                                  return _buildBentoSettingTile(
                                    icon: Icons.verified_user_outlined,
                                    title: 'KYC',
                                    subtitle: 'SEBI Profiling',
                                    badgeText: badgeText,
                                    badgeColor: badgeColor,
                                    badgeBg: badgeBg,
                                    onTap: () async {
                                      await Get.toNamed(KycRoutes.kycIndex);
                                      await mainNavController.syncKycStatus();
                                    },
                                  );
                                }),
                              ),
                            ],
                          ),
                          const SizedBox(height: 12),
                          Row(
                            children: [
                              Expanded(
                                child: Obx(() {
                                  final status = mitcController.currentStatus.value
                                      .trim()
                                      .toLowerCase();
                                  final mitc = mitcController.mitcProfile.value;
                                  final isVerified = status == 'verified' ||
                                      (mitc != null && mitc.isVerified);
                                  final isPending = status == 'pending' ||
                                      status == 'under_review' ||
                                      (mitc != null && mitc.isPending);
                                  final isRejected = status == 'rejected' ||
                                      status == 'declined' ||
                                      (mitc != null && mitc.isRejected);
                                  String badgeText = 'Required';
                                  Color badgeColor = AppColors.textSecondary;
                                  Color badgeBg = AppColors.surfaceSecondary;
                                  if (isVerified) {
                                    badgeText = 'Verified';
                                    badgeColor = AppColors.success;
                                    badgeBg = AppColors.successBg;
                                  } else if (isPending) {
                                    badgeText = 'Under Review';
                                    badgeColor = AppColors.warning;
                                    badgeBg = AppColors.warningBg;
                                  } else if (isRejected) {
                                    badgeText = 'Rejected';
                                    badgeColor = AppColors.error;
                                    badgeBg = AppColors.errorBg;
                                  }
                                  return _buildBentoSettingTile(
                                    icon: Icons.description_outlined,
                                    title: 'MITC',
                                    subtitle: 'Advisory Terms',
                                    badgeText: badgeText,
                                    badgeColor: badgeColor,
                                    badgeBg: badgeBg,
                                    onTap: () => Get.toNamed(MitcRoutes.mitcIndex),
                                  );
                                }),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: _buildBentoSettingTile(
                                  icon: Icons.receipt_long_rounded,
                                  title: 'Invoices',
                                  subtitle: 'GST & Receipts',
                                  onTap: () => Get.toNamed(InvoiceRoutes.invoice),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 16),

                          // Option 5: Regulatory Disclosures & Alerts
                          _buildSettingOptionCard(
                            icon: Icons.notifications_none_rounded,
                            iconColor: AppColors.primary,
                            iconBgColor: AppColors.primaryLight,
                            title: 'Regulatory Alerts',
                            subtitle:
                                'Compliance notices and market broadcasts',
                            onTap: () => NotificationView.open(context),
                          ),
                          const SizedBox(height: 24),

                          // Sign Out Button
                          DeskButton(
                              label: 'Sign Out',
                              icon: Icons.logout_rounded,
                              secondary: true,
                              borderColor: AppColors.brandGold,
                              onPressed: profileController.logout),
                          const SizedBox(height: 30),
                        ],
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ),
        ),
      ),
    );
  }

  Widget _buildBentoSettingTile({
    required IconData icon,
    required String title,
    required String subtitle,
    String? badgeText,
    Color? badgeColor,
    Color? badgeBg,
    required VoidCallback onTap,
  }) {
    return DeskAnimatedPress(
      onTap: onTap,
      child: Material(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(18),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(18),
          child: Container(
            padding: const EdgeInsets.all(15),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: AppColors.brandGoldBorder, width: 1.2),
              boxShadow: AppColors.cardShadow,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    DeskIconBadge.gold(icon: icon, size: 36, iconSize: 18),
                    if (badgeText != null) ...[
                      const SizedBox(width: 6),
                      Flexible(
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 7, vertical: 3.5),
                          decoration: BoxDecoration(
                            color: badgeBg ?? AppColors.surfaceSecondary,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(
                            badgeText,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: deskText.copyWith(
                              fontSize: 9,
                              fontWeight: FontWeight.w700,
                              color: badgeColor ?? AppColors.textSecondary,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
                const SizedBox(height: 12),
                Text(
                  title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: deskText.copyWith(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textHeading,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  subtitle,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: deskText.copyWith(
                    fontSize: 11,
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSettingOptionCard({
    required IconData icon,
    required Color iconColor,
    required Color iconBgColor,
    required String title,
    required String subtitle,
    String? badgeText,
    Color? badgeColor,
    Color? badgeBgColor,
    VoidCallback? onTap,
  }) {
    return DeskFadeSlideIn(
      delay: const Duration(milliseconds: 60),
      child: DeskRow(
        title: title,
        subtitle: subtitle,
        icon: icon,
        onTap: onTap,
        trailing: badgeText != null && badgeText.isNotEmpty
            ? Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
                    decoration: BoxDecoration(
                      color: badgeBgColor ?? AppColors.primaryLight,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      badgeText.toUpperCase(),
                      style: deskText.copyWith(
                        fontSize: 9.5,
                        fontWeight: FontWeight.w700,
                        color: badgeColor ?? AppColors.primary,
                        letterSpacing: 0.3,
                      ),
                    ),
                  ),
                  const SizedBox(width: 6),
                  const Icon(Icons.chevron_right_rounded,
                      color: AppColors.textMuted, size: 20),
                ],
              )
            : null,
      ),
    );
  }
}
