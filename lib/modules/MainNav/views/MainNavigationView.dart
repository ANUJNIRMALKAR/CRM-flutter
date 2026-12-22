import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../themes/colors.dart';
import '../controllers/MainNavController.dart';
import '../../Dashboard/views/DashboardView.dart';
import '../../Kyc/views/KycView.dart';
import '../../Invoice/views/InvoiceIndexView.dart';
import '../../Setting/views/SettingView.dart';

class MainNavigationView extends StatelessWidget {
  const MainNavigationView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.isRegistered<MainNavController>()
        ? Get.find<MainNavController>()
        : Get.put(MainNavController());

    final List<Widget> screens = const [
      DashboardView(),
      KycView(),
      InvoiceIndexView(),
      SettingView(),
    ];

    const items = [
      (icon: Icons.space_dashboard_rounded, label: 'Desk'),
      (icon: Icons.verified_user_outlined, label: 'KYC'),
      (icon: Icons.receipt_long_rounded, label: 'Invoices'),
      (icon: Icons.tune_rounded, label: 'Account'),
    ];

    return Scaffold(
      backgroundColor: AppColors.scaffoldBackground,
      body: Obx(() => IndexedStack(
            index: controller.currentIndex.value.clamp(0, screens.length - 1),
            children: screens,
          )),
      bottomNavigationBar: Obx(() {
        final activeIdx = controller.currentIndex.value.clamp(0, 3);
        return Container(
          decoration: BoxDecoration(
            color: Colors.white,
            border: const Border(
              top: BorderSide(color: AppColors.brandGoldBorder, width: 1.0),
            ),
            boxShadow: [
              BoxShadow(
                color: AppColors.primary.withValues(alpha: 0.06),
                blurRadius: 16,
                offset: const Offset(0, -4),
              ),
            ],
          ),
          child: SafeArea(
            top: false,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
              child: Row(
                children: List.generate(items.length, (i) {
                  final active = i == activeIdx;
                  final item = items[i];
                  return Expanded(
                    child: GestureDetector(
                      onTap: () => controller.changeTab(i),
                      behavior: HitTestBehavior.opaque,
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 220),
                        curve: Curves.easeOutCubic,
                        padding: const EdgeInsets.symmetric(
                            vertical: 8, horizontal: 6),
                        decoration: BoxDecoration(
                          color: active
                              ? AppColors.primaryLight
                              : Colors.transparent,
                          borderRadius: BorderRadius.circular(14),
                          border: active
                              ? Border.all(
                                  color: AppColors.brandGoldBorder, width: 1.0)
                              : null,
                        ),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              item.icon,
                              size: 21,
                              color: active
                                  ? AppColors.primary
                                  : AppColors.textMuted,
                            ),
                            const SizedBox(height: 3),
                            Text(
                              item.label,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                fontFamily: 'DeskSans',
                                fontSize: 11,
                                fontWeight:
                                    active ? FontWeight.w700 : FontWeight.w500,
                                color: active
                                    ? AppColors.primary
                                    : AppColors.textSecondary,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                }),
              ),
            ),
          ),
        );
      }),
    );
  }
}
