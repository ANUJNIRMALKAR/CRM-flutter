import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../themes/colors.dart';
import '../controllers/DashboardController.dart';
import '../../MainNav/controllers/MainNavController.dart';
import '../../Kyc/routes/KycRoutes.dart';
import 'widgets/KycInitialLockCard.dart';
import 'widgets/KycUnderReviewCard.dart';
import '../../Notification/views/NotificationView.dart';
import 'widgets/ActiveMessagesFeed.dart';
import '../../../widgets/DeskUi.dart';
import '../../../widgets/AppDrawer.dart';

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
      drawer: const AppDrawer(),
      // 1. Fixed, Responsive App Header with Drawer Trigger
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(68),
        child: AppBar(
          backgroundColor: AppColors.surface,
          elevation: 0,
          scrolledUnderElevation: 0,
          toolbarHeight: 68,
          automaticallyImplyLeading: false,
          titleSpacing: 14,
          bottom: const PreferredSize(
            preferredSize: Size.fromHeight(1),
            child: Divider(height: 1, color: AppColors.borderLight),
          ),
          title: Row(
            children: [
              Builder(
                builder: (ctx) => DeskAnimatedPress(
                  onTap: () => Scaffold.of(ctx).openDrawer(),
                  pressedScale: 0.92,
                  child: Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: AppColors.surfaceElevated,
                      borderRadius: BorderRadius.circular(13),
                      border: Border.all(color: AppColors.border),
                    ),
                    child: const Icon(
                      Icons.menu_rounded,
                      size: 21,
                      color: AppColors.textHeading,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Image.asset(
                'assets/system/logo_icon.png',
                width: 38,
                height: 38,
                fit: BoxFit.contain,
              ),
              const SizedBox(width: 10),
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      'CRM',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontFamily: 'DeskSans',
                        fontSize: 12.5,
                        fontWeight: FontWeight.w800,
                        color: AppColors.textHeading,
                        letterSpacing: 0.2,
                      ),
                    ),
                    SizedBox(height: 1),
                    Text(
                      'CLIENT PORTAL · DASHBOARD',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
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
                    color: AppColors.surfaceElevated,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: AppColors.border),
                  ),
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      IconButton(
                        icon: const Icon(
                          Icons.notifications_none_rounded,
                          size: 22,
                          color: AppColors.textHeading,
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
            const SizedBox(width: 16),
          ],
        ),
      ),

      // 2. Sky-Blue Airy Gradient Canvas + Responsive Body
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFFDBEAFE),
              Color(0xFFEAF3FD),
              Color(0xFFF3F8FE),
            ],
            stops: [0.0, 0.32, 1.0],
          ),
        ),
        child: SafeArea(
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

  /// Cardless Animated Editorial Header (no card container)
  Widget _buildOptimizedHeaderCard(DashboardController dashboardController) {
    final mainNav = Get.isRegistered<MainNavController>()
        ? Get.find<MainNavController>()
        : Get.put(MainNavController());

    return Obx(() {
      final rawName = dashboardController.clientName.value.trim();
      final name = (rawName.isNotEmpty && rawName != 'Client')
          ? rawName
          : 'Partner Desk';
      final kyc = mainNav.kycStatus.value;
      final isVerified = kyc == 'verified';

      return _AnimatedDeskHeader(
        clientName: name,
        isVerified: isVerified,
        kycStatus: kyc,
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

class _AnimatedDeskHeader extends StatefulWidget {
  final String clientName;
  final bool isVerified;
  final String kycStatus;

  const _AnimatedDeskHeader({
    required this.clientName,
    required this.isVerified,
    required this.kycStatus,
  });

  @override
  State<_AnimatedDeskHeader> createState() => _AnimatedDeskHeaderState();
}

class _AnimatedDeskHeaderState extends State<_AnimatedDeskHeader>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _badgeFade;
  late final Animation<double> _titleFade;
  late final Animation<Offset> _titleSlide;
  late final Animation<double> _subFade;
  late final Animation<double> _line;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1250),
    )..forward();

    _badgeFade = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.0, 0.45, curve: Curves.easeOut),
    );
    _titleFade = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.18, 0.68, curve: Curves.easeOut),
    );
    _titleSlide = Tween<Offset>(
      begin: const Offset(0, 18),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.18, 0.72, curve: Curves.easeOutCubic),
      ),
    );
    _subFade = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.45, 0.88, curve: Curves.easeOut),
    );
    _line = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.55, 1.0, curve: Curves.easeOutCubic),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final statusText = widget.isVerified
        ? 'ACTIVE & VERIFIED'
        : widget.kycStatus == 'pending'
            ? 'KYC IN REVIEW'
            : 'ACTION REQUIRED';

    return AnimatedBuilder(
      animation: _controller,
      builder: (context, _) {
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 6),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Opacity(
                opacity: _badgeFade.value,
                child: Row(
                  children: [
                    Container(
                      width: 8,
                      height: 8,
                      decoration: BoxDecoration(
                        color: widget.isVerified
                            ? AppColors.success
                            : AppColors.primary,
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: (widget.isVerified
                                    ? AppColors.success
                                    : AppColors.primary)
                                .withValues(alpha: 0.45),
                            blurRadius: 8,
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      statusText,
                      style: deskText.copyWith(
                        fontSize: 10.5,
                        fontWeight: FontWeight.w800,
                        color: AppColors.primaryDark,
                        letterSpacing: 1.5,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 8),
              Opacity(
                opacity: _titleFade.value,
                child: Transform.translate(
                  offset: _titleSlide.value,
                  child: Text(
                    widget.clientName,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: deskText.copyWith(
                      fontSize: 28,
                      fontWeight: FontWeight.w800,
                      color: AppColors.textHeading,
                      letterSpacing: -0.6 + (1.0 - _titleFade.value) * 2.0,
                      height: 1.15,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 6),
              Opacity(
                opacity: _subFade.value,
                child: Text(
                  'SEBI-compliant research & advisory workspace',
                  style: deskText.copyWith(
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                    color: AppColors.textSecondary,
                  ),
                ),
              ),
              const SizedBox(height: 14),
              ClipRRect(
                borderRadius: BorderRadius.circular(4),
                child: Container(
                  width: 96 * _line.value,
                  height: 3.5,
                  decoration: const BoxDecoration(
                    gradient: AppColors.primaryGradient,
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
