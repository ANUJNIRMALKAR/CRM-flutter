import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../themes/colors.dart';
import '../../../widgets/DeskUi.dart';
import '../controllers/NotificationController.dart';
import '../models/NotificationModels.dart';

class NotificationView extends StatefulWidget {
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
  State<NotificationView> createState() => _NotificationViewState();
}

class _NotificationViewState extends State<NotificationView> {
  bool _unreadOnly = false;

  @override
  Widget build(BuildContext context) {
    final controller = Get.isRegistered<NotificationController>()
        ? Get.find<NotificationController>()
        : Get.put(NotificationController());

    return Scaffold(
      backgroundColor: AppColors.scaffoldBackground,
      appBar: DeskAppBar(
        group: 'Notification Center',
        onBack: () => Navigator.of(context).maybePop(),
        actions: [
          IconButton(
            tooltip: 'Refresh Notifications',
            icon: const Icon(Icons.refresh_rounded,
                color: AppColors.primary, size: 22),
            onPressed: controller.loadNotifications,
          ),
        ],
      ),
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Midnight Indigo Summary Strip + Filter Toggle
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 14),
              child: Obx(() {
                final total = controller.notifications.length;
                final unread =
                    controller.notifications.where((n) => n.isUnread).length;

                return Container(
                  padding: const EdgeInsets.all(18),
                  decoration: BoxDecoration(
                    gradient: AppColors.headerGradient,
                    borderRadius: BorderRadius.circular(22),
                    boxShadow: AppColors.elevatedShadow,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Container(
                            width: 42,
                            height: 42,
                            decoration: BoxDecoration(
                              color: AppColors.brandGold.withValues(alpha: 0.2),
                              borderRadius: BorderRadius.circular(13),
                            ),
                            child: const Icon(
                              Icons.notifications_active_outlined,
                              color: AppColors.goldBright,
                              size: 21,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Alerts & Compliance',
                                  style: deskText.copyWith(
                                    fontSize: 17,
                                    fontWeight: FontWeight.w800,
                                    color: AppColors.textWhite,
                                  ),
                                ),
                                Text(
                                  '$total total · $unread unread',
                                  style: deskText.copyWith(
                                    fontSize: 12,
                                    color: AppColors.textWhite
                                        .withValues(alpha: 0.78),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 14),
                      Row(
                        children: [
                          _FilterChip(
                            label: 'All ($total)',
                            selected: !_unreadOnly,
                            onTap: () => setState(() => _unreadOnly = false),
                          ),
                          const SizedBox(width: 8),
                          _FilterChip(
                            label: 'Unread ($unread)',
                            selected: _unreadOnly,
                            onTap: () => setState(() => _unreadOnly = true),
                          ),
                        ],
                      ),
                    ],
                  ),
                );
              }),
            ),

            // Notification Feed
            Expanded(
              child: NotificationList(
                controller: controller,
                unreadOnly: _unreadOnly,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _FilterChip extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const _FilterChip({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
        decoration: BoxDecoration(
          color: selected
              ? AppColors.brandGold
              : AppColors.textWhite.withValues(alpha: 0.12),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: selected
                ? AppColors.brandGold
                : AppColors.textWhite.withValues(alpha: 0.2),
          ),
        ),
        child: Text(
          label,
          style: deskText.copyWith(
            fontSize: 12,
            fontWeight: FontWeight.w700,
            color: AppColors.textWhite,
          ),
        ),
      ),
    );
  }
}

class NotificationList extends StatelessWidget {
  final NotificationController controller;
  final bool unreadOnly;

  const NotificationList({
    super.key,
    required this.controller,
    this.unreadOnly = false,
  });

  @override
  Widget build(BuildContext context) => RefreshIndicator(
        color: AppColors.primary,
        onRefresh: controller.loadNotifications,
        child: Obx(() {
          if (controller.isLoading.value && controller.notifications.isEmpty) {
            return const Center(
              child: CircularProgressIndicator(color: AppColors.primary),
            );
          }

          final items = unreadOnly
              ? controller.notifications.where((n) => n.isUnread).toList()
              : controller.notifications.toList();

          return LayoutBuilder(builder: (context, constraints) {
            final inset = constraints.maxWidth > 688
                ? (constraints.maxWidth - 640) / 2
                : 20.0;
            return ListView.separated(
              physics: const AlwaysScrollableScrollPhysics(
                  parent: BouncingScrollPhysics()),
              padding: EdgeInsets.fromLTRB(inset, 2, inset, 28),
              itemCount: items.isEmpty ? 1 : items.length,
              separatorBuilder: (_, __) => const SizedBox(height: 12),
              itemBuilder: (context, index) {
                if (items.isEmpty) {
                  return _buildEmptyState();
                }
                final notification = items[index];
                return NotificationCard(
                  notification: notification,
                  delay: Duration(milliseconds: 45 * index.clamp(0, 6)),
                  onTap: () => controller.handleNotificationTap(notification),
                );
              },
            );
          });
        }),
      );

  Widget _buildEmptyState() {
    return DeskFadeSlideIn(
      child: Container(
        padding: const EdgeInsets.fromLTRB(24, 36, 24, 28),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(24),
          border: Border.all(color: AppColors.border, width: 1.2),
          boxShadow: AppColors.cardShadow,
        ),
        child: Column(
          children: [
            Container(
              width: 64,
              height: 64,
              decoration: BoxDecoration(
                color: AppColors.primaryLight,
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Icon(
                Icons.mark_email_read_outlined,
                size: 30,
                color: AppColors.primary,
              ),
            ),
            const SizedBox(height: 18),
            Text(
              unreadOnly ? 'No unread alerts' : 'You’re all caught up',
              style: deskText.copyWith(
                fontSize: 17.5,
                fontWeight: FontWeight.w800,
                color: AppColors.textHeading,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              'Account updates, KYC milestones, and compliance notices will appear here automatically.',
              textAlign: TextAlign.center,
              style: deskText.copyWith(
                fontSize: 12.5,
                color: AppColors.textSecondary,
                height: 1.5,
              ),
            ),
            const SizedBox(height: 20),
            DeskButton(
              label: 'Refresh Feed',
              secondary: true,
              icon: Icons.refresh_rounded,
              onPressed: controller.loadNotifications,
            ),
          ],
        ),
      ),
    );
  }
}

class NotificationCard extends StatelessWidget {
  final NotificationModel notification;
  final VoidCallback onTap;
  final Duration delay;

  const NotificationCard({
    super.key,
    required this.notification,
    required this.onTap,
    this.delay = Duration.zero,
  });

  @override
  Widget build(BuildContext context) {
    final item = notification;
    return DeskFadeSlideIn(
      delay: delay,
      child: DeskAnimatedPress(
        onTap: onTap,
        child: Material(
          color: AppColors.surface,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
            side: BorderSide(
              color: item.isUnread ? AppColors.brandGold : AppColors.border,
              width: item.isUnread ? 1.5 : 1.1,
            ),
          ),
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: onTap,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 42,
                    height: 42,
                    decoration: BoxDecoration(
                      color: item.iconBgColor,
                      borderRadius: BorderRadius.circular(13),
                    ),
                    child: Icon(item.icon, size: 21, color: item.tagColor),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              child: Text(
                                item.title,
                                style: deskText.copyWith(
                                  fontSize: 14.5,
                                  fontWeight: FontWeight.w700,
                                  color: AppColors.textHeading,
                                ),
                              ),
                            ),
                            if (item.isUnread) ...[
                              const SizedBox(width: 8),
                              Container(
                                width: 8,
                                height: 8,
                                margin: const EdgeInsets.only(top: 6),
                                decoration: const BoxDecoration(
                                  color: AppColors.brandGold,
                                  shape: BoxShape.circle,
                                ),
                              ),
                            ],
                          ],
                        ),
                        const SizedBox(height: 6),
                        Text(
                          item.message,
                          style: deskText.copyWith(
                            fontSize: 12.5,
                            height: 1.5,
                            color: AppColors.textSecondary,
                          ),
                        ),
                        const SizedBox(height: 12),
                        Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 9, vertical: 4),
                              decoration: BoxDecoration(
                                color: item.iconBgColor,
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Text(
                                item.tag,
                                style: deskText.copyWith(
                                  fontSize: 10,
                                  color: item.tagColor,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                            const Spacer(),
                            Text(
                              item.time,
                              style: deskText.copyWith(
                                fontSize: 10.5,
                                fontWeight: FontWeight.w500,
                                color: AppColors.textMuted,
                              ),
                            ),
                          ],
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
  }
}
