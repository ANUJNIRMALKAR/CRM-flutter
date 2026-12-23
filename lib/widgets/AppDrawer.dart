import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../modules/Invoice/routes/InvoiceRoutes.dart';
import '../modules/Kyc/routes/KycRoutes.dart';
import '../modules/MainNav/controllers/MainNavController.dart';
import '../modules/Mitc/routes/MitcRoutes.dart';
import '../modules/Notification/views/NotificationView.dart';
import '../modules/Profile/controllers/ProfileController.dart';
import '../modules/Profile/routes/ProfileRoutes.dart';
import '../modules/Setting/routes/SettingRoutes.dart';
import '../themes/colors.dart';
import 'desk_exact.dart';

class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  void _navigate(BuildContext context, VoidCallback action) {
    Navigator.of(context).pop();
    Future.delayed(const Duration(milliseconds: 60), action);
  }

  @override
  Widget build(BuildContext context) {
    final mainNav = Get.isRegistered<MainNavController>()
        ? Get.find<MainNavController>()
        : Get.put(MainNavController());

    return Drawer(
      backgroundColor: AppColors.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.horizontal(right: Radius.circular(28)),
      ),
      child: Column(
        children: [
          // Midnight Indigo Header
          Container(
            width: double.infinity,
            padding: const EdgeInsets.fromLTRB(22, 18, 22, 22),
            decoration: const BoxDecoration(
              gradient: AppColors.headerGradient,
              borderRadius: BorderRadius.only(
                bottomRight: Radius.circular(28),
              ),
            ),
            child: SafeArea(
              bottom: false,
              child: Obx(() {
                final user = mainNav.currentUser.value;
                final name = (user?.name ?? '').trim().isNotEmpty
                    ? user!.name.trim()
                    : 'Client Partner';
                final email = (user?.email ?? '').trim().isNotEmpty
                    ? user!.email.trim()
                    : 'CRM Client Desk';
                final initial = name[0].toUpperCase();
                final kyc = mainNav.kycStatus.value;

                final kycLabel = kyc == 'verified'
                    ? 'KYC Verified'
                    : kyc == 'pending'
                        ? 'KYC In Review'
                        : kyc == 'rejected'
                            ? 'KYC Action Needed'
                            : 'KYC Pending';

                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          width: 52,
                          height: 52,
                          decoration: BoxDecoration(
                            color: AppColors.surface,
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: AppColors.brandGold,
                              width: 2,
                            ),
                          ),
                          child: Center(
                            child: Text(
                              initial,
                              style: deskText.copyWith(
                                fontSize: 20,
                                fontWeight: FontWeight.w800,
                                color: AppColors.primary,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                name,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: deskText.copyWith(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w700,
                                  color: AppColors.textWhite,
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                email,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: deskText.copyWith(
                                  fontSize: 11.5,
                                  color: AppColors.textWhite
                                      .withValues(alpha: 0.78),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 11, vertical: 5),
                      decoration: BoxDecoration(
                        color: AppColors.brandGold.withValues(alpha: 0.2),
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: AppColors.goldBright.withValues(alpha: 0.55),
                        ),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(Icons.verified_user_outlined,
                              size: 13, color: AppColors.goldBright),
                          const SizedBox(width: 6),
                          Text(
                            kycLabel,
                            style: deskText.copyWith(
                              fontSize: 11,
                              fontWeight: FontWeight.w700,
                              color: AppColors.textWhite,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                );
              }),
            ),
          ),

          // Navigation Options
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(14, 16, 14, 12),
              children: [
                const _DrawerSectionLabel('WORKSPACE'),
                _DrawerTile(
                  icon: Icons.verified_user_outlined,
                  title: 'KYC Verification',
                  subtitle: 'Identity & compliance',
                  onTap: () => _navigate(
                      context, () => Get.toNamed(KycRoutes.kycIndex)),
                ),
                _DrawerTile(
                  icon: Icons.receipt_long_rounded,
                  title: 'Invoices & Billing',
                  subtitle: 'Subscriptions & receipts',
                  onTap: () => _navigate(
                      context, () => Get.toNamed(InvoiceRoutes.invoiceIndex)),
                ),
                _DrawerTile(
                  icon: Icons.gavel_rounded,
                  title: 'MITC Agreements',
                  subtitle: 'Terms & consent',
                  onTap: () =>
                      _navigate(context, () => Get.toNamed(MitcRoutes.mitc)),
                ),
                const SizedBox(height: 10),
                const Divider(color: AppColors.borderLight),
                const SizedBox(height: 10),
                const _DrawerSectionLabel('ACCOUNT'),
                _DrawerTile(
                  icon: Icons.notifications_none_rounded,
                  title: 'Notifications',
                  subtitle: 'Alerts & announcements',
                  onTap: () => _navigate(
                    context,
                    () {
                      final navCtx = Get.context;
                      if (navCtx != null) {
                        NotificationView.open(navCtx);
                      }
                    },
                  ),
                ),
                _DrawerTile(
                  icon: Icons.person_outline_rounded,
                  title: 'My Profile',
                  subtitle: 'Personal & bank details',
                  onTap: () => _navigate(
                      context, () => Get.toNamed(ProfileRoutes.profile)),
                ),
                _DrawerTile(
                  icon: Icons.tune_rounded,
                  title: 'Settings',
                  subtitle: 'Preferences & support',
                  onTap: () => _navigate(
                      context, () => Get.toNamed(SettingRoutes.setting)),
                ),
              ],
            ),
          ),

          // Bottom Sign Out & Brand Footer
          Container(
            padding: const EdgeInsets.fromLTRB(14, 10, 14, 16),
            decoration: const BoxDecoration(
              border: Border(
                top: BorderSide(color: AppColors.borderLight),
              ),
            ),
            child: SafeArea(
              top: false,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Material(
                    color: AppColors.errorBg,
                    borderRadius: BorderRadius.circular(16),
                    child: InkWell(
                      borderRadius: BorderRadius.circular(16),
                      onTap: () => _navigate(context, () {
                        final profileCtrl =
                            Get.isRegistered<ProfileController>()
                                ? Get.find<ProfileController>()
                                : Get.put(ProfileController());
                        profileCtrl.logout();
                      }),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 14, vertical: 12),
                        child: Row(
                          children: [
                            Container(
                              width: 36,
                              height: 36,
                              decoration: BoxDecoration(
                                color: AppColors.error.withValues(alpha: 0.14),
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: const Icon(
                                Icons.logout_rounded,
                                size: 18,
                                color: AppColors.error,
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Text(
                                'Sign Out',
                                style: deskText.copyWith(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w700,
                                  color: AppColors.error,
                                ),
                              ),
                            ),
                            const Icon(
                              Icons.arrow_forward_ios_rounded,
                              size: 14,
                              color: AppColors.error,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Image.asset(
                        'assets/system/logo_icon.png',
                        width: 18,
                        height: 18,
                        fit: BoxFit.contain,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        'CRM Client Portal',
                        style: deskText.copyWith(
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                          color: AppColors.textMuted,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _DrawerSectionLabel extends StatelessWidget {
  final String text;
  const _DrawerSectionLabel(this.text);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(10, 4, 10, 8),
      child: Text(
        text,
        style: deskText.copyWith(
          fontSize: 10.5,
          fontWeight: FontWeight.w800,
          color: AppColors.textMuted,
          letterSpacing: 1.0,
        ),
      ),
    );
  }
}

class _DrawerTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  const _DrawerTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 4),
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(16),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(16),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 9),
            child: Row(
              children: [
                Container(
                  width: 38,
                  height: 38,
                  decoration: BoxDecoration(
                    color: AppColors.primaryLight,
                    borderRadius: BorderRadius.circular(11),
                  ),
                  child: Icon(icon, size: 19, color: AppColors.primary),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: deskText.copyWith(
                          fontSize: 13.5,
                          fontWeight: FontWeight.w700,
                          color: AppColors.textHeading,
                        ),
                      ),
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
                const Icon(
                  Icons.chevron_right_rounded,
                  size: 18,
                  color: AppColors.textMuted,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
