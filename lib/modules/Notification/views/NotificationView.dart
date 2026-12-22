import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../themes/colors.dart';
import '../../../widgets/DeskUi.dart';
import '../controllers/NotificationController.dart';
import '../models/NotificationModels.dart';

class NotificationView extends StatelessWidget {
  const NotificationView({super.key});

  static void open(BuildContext context) {
    final controller = Get.isRegistered<NotificationController>()
        ? Get.find<NotificationController>()
        : Get.put(NotificationController());
    controller.selectedTab.value = 0;
    controller.loadAll();
    Navigator.of(context).push(
        MaterialPageRoute<void>(builder: (_) => const NotificationView()));
  }

  @override
  Widget build(BuildContext context) {
    final controller = Get.isRegistered<NotificationController>()
        ? Get.find<NotificationController>()
        : Get.put(NotificationController());
    return Scaffold(
      backgroundColor: AppColors.scaffoldBackground,
      appBar: DeskAppBar(
          group: 'Notifications',
          onBack: () => Navigator.of(context).maybePop(),
          actions: [
        IconButton(
          tooltip: 'Refresh Notifications',
          icon: const Icon(Icons.refresh_rounded,
              color: AppColors.primary, size: 22),
          onPressed: controller.loadNotifications,
        ),
      ]),
      body: SafeArea(
        child: DeskRibbonBackdrop(
          child:
              Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          Padding(
              padding: const EdgeInsets.fromLTRB(24, 18, 24, 16),
              child: DeskFadeSlideIn(
                delay: const Duration(milliseconds: 40),
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(
                      color: AppColors.brandGold,
                      width: 1.5,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.brandGold.withValues(alpha: 0.12),
                        blurRadius: 14,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  clipBehavior: Clip.antiAlias,
                  child: DeskShimmerSweep(
                    sheenColor: AppColors.brandGold.withValues(alpha: 0.12),
                    child: const Padding(
                      padding:
                          EdgeInsets.symmetric(horizontal: 18, vertical: 14),
                      child: DeskHero(
                          title: 'Notifications',
                          subtitle:
                              'Your account updates and compliance notices.'),
                    ),
                  ),
                ),
              )),
          Expanded(child: NotificationList(controller: controller)),
        ]),
        ),
      ),
    );
  }
}

class NotificationList extends StatelessWidget {
  final NotificationController controller;
  const NotificationList({super.key, required this.controller});

  @override
  Widget build(BuildContext context) => RefreshIndicator(
      color: AppColors.primary,
      onRefresh: controller.loadNotifications,
      child: Obx(() {
        if (controller.isLoading.value && controller.notifications.isEmpty) {
          return const Center(
              child: CircularProgressIndicator(color: AppColors.primary));
        }
        return LayoutBuilder(builder: (context, constraints) {
          final inset = constraints.maxWidth > 688
              ? (constraints.maxWidth - 640) / 2
              : 24.0;
          return ListView.separated(
              physics: const AlwaysScrollableScrollPhysics(
                  parent: BouncingScrollPhysics()),
              padding: EdgeInsets.fromLTRB(inset, 0, inset, 28),
              itemCount: controller.notifications.isEmpty
                  ? 1
                  : controller.notifications.length,
              separatorBuilder: (_, __) => const SizedBox(height: 14),
              itemBuilder: (context, index) {
                if (controller.notifications.isEmpty) {
                  return _buildEmptyState();
                }
                final notification = controller.notifications[index];
                return NotificationCard(
                    notification: notification,
                    delay: Duration(milliseconds: 55 * index.clamp(0, 6)),
                    onTap: () =>
                        controller.handleNotificationTap(notification));
              });
        });
      }));

  Widget _buildEmptyState() {
    return DeskFadeSlideIn(
      delay: const Duration(milliseconds: 80),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(24),
          border: Border.all(color: AppColors.brandGoldBorder, width: 1.2),
          boxShadow: AppColors.cardShadow,
        ),
        clipBehavior: Clip.antiAlias,
        child: DeskShimmerSweep(
          sheenColor: AppColors.primary.withValues(alpha: 0.06),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(24, 34, 24, 26),
            child: Column(
              children: [
                DeskScalePopIn(
                  delay: const Duration(milliseconds: 140),
                  child: DeskFloatingWidget(
                    distance: 4,
                    child: DeskSonarRing(
                      size: 100,
                      color: AppColors.gold,
                      child: Stack(
                        alignment: Alignment.center,
                        children: [
                          Container(
                            width: 62,
                            height: 62,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              gradient: AppColors.primaryGradient,
                              boxShadow: [
                                BoxShadow(
                                  color:
                                      AppColors.primary.withValues(alpha: 0.25),
                                  blurRadius: 14,
                                  offset: const Offset(0, 5),
                                ),
                              ],
                            ),
                            child: const Icon(
                              Icons.notifications_none_rounded,
                              size: 28,
                              color: Colors.white,
                            ),
                          ),
                          const Positioned(
                            top: 14,
                            right: 14,
                            child: DeskPulseDot(
                              color: Color(0xFF10B981),
                              size: 8,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 18),
                Text(
                  'You’re all caught up',
                  style: deskText.copyWith(
                    fontSize: 17,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textHeading,
                    letterSpacing: -0.2,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  'Account updates, KYC milestones, and compliance notices will appear here automatically.',
                  textAlign: TextAlign.center,
                  style: deskText.copyWith(
                    fontSize: 12.5,
                    color: AppColors.textSecondary,
                    height: 1.55,
                  ),
                ),
                const SizedBox(height: 22),
                DeskButton(
                  label: 'Check for Updates',
                  secondary: true,
                  icon: Icons.refresh_rounded,
                  onPressed: controller.loadNotifications,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class NotificationCard extends StatelessWidget {
  final NotificationModel notification;
  final VoidCallback onTap;
  final Duration delay;
  const NotificationCard(
      {super.key,
      required this.notification,
      required this.onTap,
      this.delay = Duration.zero});

  @override
  Widget build(BuildContext context) {
    final item = notification;
    return DeskFadeSlideIn(
      delay: delay,
      child: DeskAnimatedPress(
        onTap: onTap,
        child: Material(
          color: Colors.white,
          shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
              side: BorderSide(
                  color: item.isUnread
                      ? AppColors.brandGold
                      : AppColors.brandGoldBorder,
                  width: item.isUnread ? 1.5 : 1.1)),
          clipBehavior: Clip.antiAlias,
          child: DeskShimmerSweep(
            sheenColor: item.isUnread
                ? AppColors.primary.withValues(alpha: 0.08)
                : const Color(0x0D64748B),
            child: InkWell(
              onTap: onTap,
              child: Padding(
                padding: const EdgeInsets.all(18),
                child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Container(
                    width: 4,
                    height: 44,
                    margin: const EdgeInsets.only(right: 10, top: 2),
                    decoration: BoxDecoration(
                      color: item.isUnread
                          ? AppColors.brandGold
                          : AppColors.border,
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                  DeskScalePopIn(
                    delay: delay + const Duration(milliseconds: 80),
                    child: Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                            color: item.iconBgColor, shape: BoxShape.circle),
                        child: Icon(item.icon, size: 22, color: item.tagColor)),
                  ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                              child: Text(item.title,
                                  style: deskText.copyWith(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w600))),
                          if (item.isUnread) ...[
                            const SizedBox(width: 8),
                            const Padding(
                                padding: EdgeInsets.only(top: 6),
                                child: DeskPulseDot(
                                    color: AppColors.primary, size: 7)),
                          ],
                        ]),
                    const SizedBox(height: 7),
                    Text(item.message,
                        style: deskText.copyWith(
                            fontSize: 12,
                            height: 1.65,
                            color: AppColors.textSecondary)),
                    const SizedBox(height: 14),
                    Wrap(
                        spacing: 12,
                        runSpacing: 8,
                        crossAxisAlignment: WrapCrossAlignment.center,
                        children: [
                          Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 9, vertical: 4),
                              decoration: BoxDecoration(
                                  color: item.iconBgColor,
                                  borderRadius: BorderRadius.circular(7)),
                              child: Text(item.tag,
                                  style: deskText.copyWith(
                                      fontSize: 10,
                                      color: item.tagColor,
                                      fontWeight: FontWeight.w600))),
                          Text(item.time,
                              style: deskText.copyWith(
                                  fontSize: 10,
                                  color: AppColors.textSecondary)),
                        ]),
                  ]),
            ),
          ]),
        ),
      ),
      ),
      ),
      ),
    );
  }
}