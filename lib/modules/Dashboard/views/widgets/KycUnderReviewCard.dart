import 'package:flutter/material.dart';
import '../../../../widgets/DeskUi.dart';
import '../../../../themes/colors.dart';

class KycUnderReviewCard extends StatelessWidget {
  final String? referenceId;
  const KycUnderReviewCard({super.key, this.referenceId});
  @override
  Widget build(BuildContext context) => DeskFadeSlideIn(
        delay: const Duration(milliseconds: 90),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: BorderRadius.circular(22),
                border: Border.all(color: AppColors.brandGoldBorder, width: 1.2),
                boxShadow: AppColors.cardShadow,
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  DeskIconBadge.gold(
                    icon: Icons.schedule_rounded,
                    size: 44,
                    iconSize: 22,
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
                              'VERIFICATION IN PROGRESS',
                              style: deskText.copyWith(
                                fontSize: 10,
                                fontWeight: FontWeight.w700,
                                color: AppColors.goldDark,
                                letterSpacing: 0.5,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'KYC Under Review',
                          style: deskText.copyWith(
                            fontSize: 16.5,
                            fontWeight: FontWeight.w700,
                            color: AppColors.textHeading,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          'Your submitted identity documents are being reviewed by our compliance team.${referenceId != null && referenceId!.isNotEmpty ? '\nReference: $referenceId' : ''}',
                          style: deskText.copyWith(
                            fontSize: 12.5,
                            color: AppColors.textSecondary,
                            height: 1.5,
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
      );
}
