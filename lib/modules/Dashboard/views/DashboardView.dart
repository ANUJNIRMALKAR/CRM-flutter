import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../themes/colors.dart';
import '../controllers/DashboardController.dart';
import '../../MainNav/controllers/MainNavController.dart';
import '../../Setting/routes/SettingRoutes.dart';
import '../../Kyc/routes/KycRoutes.dart';
import 'widgets/KycInitialLockCard.dart';
import 'widgets/KycUnderReviewCard.dart';
import '../../Notification/views/NotificationView.dart';
import 'widgets/ActiveMessagesFeed.dart';
import '../../../widgets/DeskUi.dart';

/// Highly Optimized, Responsive Dashboard View matching the exact original design
class DashboardView extends StatelessWidget {
  const DashboardView({super.key});

  @override
  Widget build(BuildContext context) {
    final dashboardController = Get.isRegistered<DashboardController>()
        ? Get.find<DashboardController>()
        : Get.put(DashboardController());

    final mainNavController = Get.isRegistered<MainNavController>()
        ? Get.find<MainNavController>()
        : Get.put(MainNavController());

    return Scaffold(
      backgroundColor: AppColors.scaffoldBackground,
      // 1. Sleek, Modern App Header matching screenshot exactly
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(68),
        child: AppBar(
          backgroundColor: Colors.white,
          elevation: 0,
          scrolledUnderElevation: 0,
          toolbarHeight: 68,
          automaticallyImplyLeading: false,
          titleSpacing: 20,
          title: Row(
            children: [
              Image.asset(
                'assets/system/logo_icon.png',
                width: 48,
                height: 48,
                fit: BoxFit.contain,
              ),
              const SizedBox(width: 12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: const [
                  Text(
                    'NM RESEARCH PARTNER',
                    style: TextStyle(
                      fontFamily: 'DeskSans',
                      fontSize: 12,
                      fontWeight: FontWeight.w800,
                      color: AppColors.textHeading,
                      letterSpacing: 0.2,
                    ),
                  ),
                  SizedBox(height: 1),
                  Text(
                    'PRIVATE LIMITED · DASHBOARD',
                    style: TextStyle(
                      fontFamily: 'DeskSans',
                      fontSize: 8.5,
                      fontWeight: FontWeight.w700,
                      color: AppColors.brandGold,
                      letterSpacing: 0.5,
                    ),
                  ),
                ],
              ),
            ],
          ),
          actions: [
            Obx(() {
              final unread = dashboardController.unreadNotificationsCount.value;
              return DeskAnimatedPress(
                onTap: () => NotificationView.open(context),
                pressedScale: 0.92,
                child: Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: const Color(0xFFEFF2F8),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      IconButton(
                        icon: const Icon(
                          Icons.notifications_none_rounded,
                          size: 22,
                          color: Color(0xFF0F1E36),
                        ),
                        tooltip: 'Notifications & Alerts',
                        onPressed: () => NotificationView.open(context),
                      ),
                      if (unread > 0)
                        const Positioned(
                          top: 8,
                          right: 9,
                          child: DeskPulseDot(
                            color: Color(0xFFFF4B4B),
                            size: 7,
                          ),
                        ),
                    ],
                  ),
                ),
              );
            }),
            const SizedBox(width: 10),
            DeskAnimatedPress(
              onTap: () => Get.toNamed(SettingRoutes.setting),
              pressedScale: 0.92,
              child: Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: const Color(0xFFEFF2F8),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: IconButton(
                  icon: const Icon(
                    Icons.settings_outlined,
                    size: 22,
                    color: Color(0xFF0F1E36),
                  ),
                  tooltip: 'Setting',
                  onPressed: () => Get.toNamed(SettingRoutes.setting),
                ),
              ),
            ),
            const SizedBox(width: 20),
          ],
        ),
      ),

      // 2. Responsive Body with Refresh Indicator
      body: SafeArea(
        child: DeskRibbonBackdrop(
          child: RefreshIndicator(
            onRefresh: () async {
              await dashboardController.syncDashboard();
              await mainNavController.syncUserAndKyc();
            },
            color: AppColors.primary,
          child: LayoutBuilder(
            builder: (context, constraints) {
              final isWide = constraints.maxWidth > 700;
              final hPadding = isWide ? 32.0 : 20.0;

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
                        vertical: 18,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          // 1. Executive Welcome Banner Card
                          DeskFadeSlideIn(
                            delay: const Duration(milliseconds: 50),
                            child: _buildOptimizedHeaderCard(
                                dashboardController),
                          ),

                          const SizedBox(height: 18),

                          // 2. Dynamic KYC Status Cards / Messages Feed
                          Obx(() {
                            final isLoading =
                                dashboardController.isLoading.value;
                            final status = dashboardController.kycStatus.value
                                .trim()
                                .toLowerCase();
                            final isSubmitted =
                                dashboardController.isKycSubmitted.value;
                            final kyc = dashboardController.kycProfile.value;

                            // 1. Loading State
                            if (isLoading) {
                              return Container(
                                padding:
                                    const EdgeInsets.symmetric(vertical: 48),
                                alignment: Alignment.center,
                                child: const CircularProgressIndicator(
                                  strokeWidth: 2.5,
                                  color: AppColors.primary,
                                ),
                              );
                            }

                            // 2. Verified State -> Shows Real Messages Feed with Section Heading
                            final bool isVerifiedState =
                                (kyc != null && kyc.isVerified) ||
                                    status == 'verified' ||
                                    status == 'active' ||
                                    status == 'approved' ||
                                    status == 'completed';

                            if (isVerifiedState) {
                              return _buildVerifiedActiveCard(
                                  dashboardController.clientName.value);
                            }

                            // 3. Rejected State
                            final bool isRejectedState =
                                (kyc != null && kyc.isRejected) ||
                                    status == 'rejected' ||
                                    status == 'declined' ||
                                    status == 'action_required';

                            if (isRejectedState) {
                              return _buildRejectedCard(
                                  dashboardController.rejectionReason.value);
                            }

                            // 4. Pending / Under Review State
                            final bool isPendingState = isSubmitted ||
                                (kyc != null && kyc.isPending) ||
                                status == 'pending' ||
                                status == 'under_review' ||
                                status == 'submitted';

                            if (isPendingState) {
                              return KycUnderReviewCard(
                                referenceId:
                                    dashboardController.referenceId.value,
                              );
                            }

                            // 5. Default / Fallback: Lock Card with "Start KYC" button
                            return const KycInitialLockCard();
                          }),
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

  /// Clean, understated Welcome Header with subtle orbital initial & time-aware greeting
  Widget _buildOptimizedHeaderCard(DashboardController dashboardController) {
    return Obx(() {
      final rawName = dashboardController.clientName.value.trim();
      final name = (rawName.isNotEmpty && rawName != 'Client')
          ? rawName
          : 'Trader';
      final displayName = name.endsWith('.') ? name : '$name.';
      final initial = name.isNotEmpty ? name[0].toUpperCase() : 'T';
      final hour = DateTime.now().hour;
      final greeting = hour < 12
          ? 'Good morning,'
          : hour < 17
              ? 'Good afternoon,'
              : 'Good evening,';

      return Desk3DTiltCard(
        borderRadius: 22,
        child: DeskLiquidGoldBorder(
          borderRadius: 22,
          child: Container(
            decoration: BoxDecoration(
              gradient: AppColors.headerGradient,
              borderRadius: BorderRadius.circular(22),
              boxShadow: AppColors.elevatedShadow,
            ),
            clipBehavior: Clip.antiAlias,
            child: DeskShimmerSweep(
              sheenColor: AppColors.gold.withValues(alpha: 0.14),
              child: Padding(
                padding: const EdgeInsets.fromLTRB(18, 18, 18, 12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    DeskScalePopIn(
                      delay: const Duration(milliseconds: 80),
                      child: Container(
                        width: 46,
                        height: 46,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: Colors.white,
                          border: Border.all(
                            color: AppColors.goldBright,
                            width: 2.2,
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withValues(alpha: 0.2),
                              blurRadius: 10,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        child: Center(
                          child: Text(
                            initial,
                            style: const TextStyle(
                              fontFamily: 'DeskSans',
                              fontSize: 18,
                              fontWeight: FontWeight.w800,
                              color: AppColors.primary,
                            ),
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
                            greeting,
                            style: deskText.copyWith(
                              fontSize: 11.5,
                              fontWeight: FontWeight.w500,
                              color: Colors.white.withValues(alpha: 0.78),
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            displayName,
                            style: const TextStyle(
                              fontFamily: 'DeskSans',
                              fontSize: 18.5,
                              fontWeight: FontWeight.w700,
                              color: Colors.white,
                              letterSpacing: -0.2,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          const SizedBox(height: 3),
                          Text(
                            'Market research & regulatory portal',
                            style: deskText.copyWith(
                              fontSize: 11,
                              color: AppColors.goldBright.withValues(alpha: 0.92),
                              fontWeight: FontWeight.w500,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                    ),
                  ],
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
      ),
      );
    });
  }

  /// Section Header: Gold gradient bar + "Messages & Advisories"
  Widget _buildSectionHeader() {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Row(
        children: [
          Container(
            width: 4.5,
            height: 20,
            decoration: BoxDecoration(
              gradient: AppColors.goldGradient,
              borderRadius: BorderRadius.circular(3),
            ),
          ),
          const SizedBox(width: 10),
          const Expanded(
            child: Text(
              'Messages & Advisories',
              style: TextStyle(
                fontFamily: 'DeskSans',
                fontSize: 18.5,
                fontWeight: FontWeight.w700,
                color: AppColors.textHeading,
                letterSpacing: -0.25,
              ),
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: AppColors.goldLight,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: AppColors.goldBorder),
            ),
            child: const Text(
              'Research Feed',
              style: TextStyle(
                fontFamily: 'DeskSans',
                fontSize: 10.5,
                fontWeight: FontWeight.w700,
                color: AppColors.goldDark,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildVerifiedActiveCard(String clientName) {
    final dash = Get.isRegistered<DashboardController>()
        ? Get.find<DashboardController>()
        : Get.put(DashboardController());

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Obx(() {
          if (dash.isExpired.value) {
            return const SizedBox.shrink();
          }
          return _buildSectionHeader();
        }),
        ActiveMessagesFeed(clientName: clientName),
      ],
    );
  }

  Widget _buildRejectedCard(String? reason) {
    final displayReason = reason != null && reason.isNotEmpty
        ? reason
        : 'Identity proofs were incomplete or unreadable.';

    return DeskFadeSlideIn(
      delay: const Duration(milliseconds: 90),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          DeskNote(
            title: 'Action Needed',
            description: displayReason,
            color: AppColors.error,
            icon: Icons.priority_high_rounded,
          ),
          const SizedBox(height: 18),
          DeskButton(
            label: 'Re-submit KYC Documents',
            goldBorder: true,
            onPressed: () => Get.toNamed(KycRoutes.kycIndex),
          ),
        ],
      ),
    );
  }
}
