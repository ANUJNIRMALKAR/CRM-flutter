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
        return SafeArea(
          top: false,
          child: Container(
            margin: const EdgeInsets.fromLTRB(14, 6, 14, 12),
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 7),
            decoration: BoxDecoration(
              color: AppColors.bottomNavBg,
              borderRadius: BorderRadius.circular(24),
              border: Border.all(color: AppColors.border, width: 1.1),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.45),
                  blurRadius: 22,
                  offset: const Offset(0, 8),
                ),
                BoxShadow(
                  color: AppColors.primary.withValues(alpha: 0.08),
                  blurRadius: 12,
                  offset: const Offset(0, -2),
                ),
              ],
            ),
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
                        gradient: active ? AppColors.primaryGradient : null,
                        borderRadius: BorderRadius.circular(18),
                        boxShadow: active ? AppColors.glowPrimary : null,
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            item.icon,
                            size: 20,
                            color: active
                                ? AppColors.textWhite
                                : AppColors.textMuted,
                          ),
                          const SizedBox(height: 3),
                          Text(
                            item.label,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontFamily: 'DeskSans',
                              fontSize: 10.5,
                              fontWeight:
                                  active ? FontWeight.w700 : FontWeight.w500,
                              color: active
                                  ? AppColors.textWhite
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
        );
      }),
    );
  }
}
