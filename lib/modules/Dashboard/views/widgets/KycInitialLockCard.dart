import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../themes/colors.dart';
import '../../../../widgets/DeskUi.dart';
import '../../../Kyc/routes/KycRoutes.dart';

class KycInitialLockCard extends StatelessWidget {
  const KycInitialLockCard({super.key});

  @override
  Widget build(BuildContext context) {
    return DeskFadeSlideIn(
      delay: const Duration(milliseconds: 90),
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(24),
          border: Border.all(color: AppColors.brandGoldBorder, width: 1.2),
          boxShadow: AppColors.elevatedShadow,
        ),
        clipBehavior: Clip.antiAlias,
        child: DeskShimmerSweep(
          sheenColor: AppColors.primary.withValues(alpha: 0.08),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(22, 24, 22, 22),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  children: [
                    DeskFloatingWidget(
                      distance: 3,
                      child: Container(
                        width: 48,
                        height: 48,
                        decoration: BoxDecoration(
                          gradient: AppColors.primaryGradient,
                          borderRadius: BorderRadius.circular(15),
                          boxShadow: [
                            BoxShadow(
                              color: AppColors.primary.withValues(alpha: 0.25),
                              blurRadius: 12,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        child: const Icon(
                          Icons.verified_user_outlined,
                          color: AppColors.surface,
                          size: 24,
                        ),
                      ),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              const DeskPulseDot(
                                  color: AppColors.gold, size: 6.5),
                              const SizedBox(width: 6),
                              Text(
                                'ACTION REQUIRED',
                                style: deskText.copyWith(
                                  fontSize: 10,
                                  fontWeight: FontWeight.w700,
                                  color: AppColors.primary,
                                  letterSpacing: 0.6,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 3),
                          Text(
                            'KYC Verification Required',
                            style: deskText.copyWith(
                              fontSize: 17,
                              fontWeight: FontWeight.w700,
                              color: AppColors.textHeading,
                              letterSpacing: -0.2,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Text(
                  'Complete your paperless identity verification to unlock real-time research calls, market insights, and advisory updates.',
                  style: deskText.copyWith(
                    fontSize: 13,
                    color: AppColors.textSecondary,
                    height: 1.55,
                  ),
                ),
                const SizedBox(height: 20),
                DeskButton(
                  label: 'Start KYC',
                  icon: Icons.arrow_circle_right_outlined,
                  positive: true,
                  onPressed: () => Get.toNamed(KycRoutes.kycIndex),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
