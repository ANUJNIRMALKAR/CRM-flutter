import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../widgets/DeskUi.dart';
import '../../../themes/colors.dart';
import '../controllers/InvoiceController.dart';

class InvoiceIndexView extends StatelessWidget {
  const InvoiceIndexView({super.key});
  @override
  Widget build(BuildContext context) {
    final controller = Get.isRegistered<InvoiceController>()
        ? Get.find<InvoiceController>()
        : Get.put(InvoiceController());
    return Scaffold(
        appBar:
            DeskAppBar(group: 'Billing', onBack: () => deskPop(context), actions: [
          IconButton(
              tooltip: 'Refresh Invoices',
              icon: const Icon(Icons.refresh_rounded),
              onPressed: () => controller.loadInvoices(refresh: true))
        ]),
        body: DeskBody(
            onRefresh: () => controller.loadInvoices(refresh: true),
            children: [
              const DeskFadeSlideIn(
                delay: Duration(milliseconds: 40),
                child: DeskHero(
                    title: 'Tax Invoices & Receipts',
                    subtitle:
                        'Official GST invoices, validity records, and payment receipts.'),
              ),
              const SizedBox(height: 20),

              // 1. Billing Summary Hero Banner
              DeskFadeSlideIn(
                delay: const Duration(milliseconds: 90),
                child: Desk3DTiltCard(
                  borderRadius: 22,
                  child: DeskLiquidGoldBorder(
                    borderRadius: 22,
                    child: Obx(() => Container(
                          decoration: BoxDecoration(
                            gradient: AppColors.headerGradient,
                            borderRadius: BorderRadius.circular(22),
                            boxShadow: AppColors.elevatedShadow,
                          ),
                      clipBehavior: Clip.antiAlias,
                      child: DeskShimmerSweep(
                        sheenColor: AppColors.gold.withValues(alpha: 0.14),
                        child: Padding(
                          padding: const EdgeInsets.all(20),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Container(
                                    width: 40,
                                    height: 40,
                                    decoration: BoxDecoration(
                                      color: Colors.white
                                          .withValues(alpha: 0.12),
                                      borderRadius: BorderRadius.circular(12),
                                      border: Border.all(
                                        color: AppColors.goldBright
                                            .withValues(alpha: 0.45),
                                      ),
                                    ),
                                    child: const Icon(
                                      Icons.receipt_long_rounded,
                                      color: AppColors.goldBright,
                                      size: 20,
                                    ),
                                  ),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          'TOTAL PAID',
                                          style: deskText.copyWith(
                                            fontSize: 10,
                                            fontWeight: FontWeight.w700,
                                            color: AppColors.goldBright,
                                            letterSpacing: 0.8,
                                          ),
                                        ),
                                        const SizedBox(height: 2),
                                        Text(
                                          controller.totalPaidAmount,
                                          style: const TextStyle(
                                            fontFamily: 'DeskSans',
                                            fontSize: 22,
                                            fontWeight: FontWeight.w800,
                                            color: AppColors.surface,
                                            letterSpacing: -0.3,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 16),
                              Row(
                                children: [
                                  _summaryPill(
                                      'Total', controller.totalInvoices),
                                  const SizedBox(width: 8),
                                  _summaryPill('Approved',
                                      controller.approvedInvoices),
                                  const SizedBox(width: 8),
                                  _summaryPill(
                                      'Pending', controller.pendingInvoices),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                    )),
                  ),
                ),
              ),
              const SizedBox(height: 16),

              // 2. Animated Filter Pills
              Obx(() => SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    physics: const BouncingScrollPhysics(),
                    child: Row(
                      children: ['all', 'approved', 'pending', 'cancelled']
                          .map((filter) {
                        final selected =
                            controller.selectedFilter.value == filter;
                        final label =
                            '${filter[0].toUpperCase()}${filter.substring(1)}';
                        return Padding(
                          padding: const EdgeInsets.only(right: 8),
                          child: GestureDetector(
                            onTap: () => controller.setFilter(filter),
                            child: AnimatedContainer(
                              duration: const Duration(milliseconds: 220),
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 14, vertical: 8),
                              decoration: BoxDecoration(
                                gradient: selected
                                    ? AppColors.primaryGradient
                                    : null,
                                color: selected ? null : AppColors.surface,
                                borderRadius: BorderRadius.circular(20),
                                border: Border.all(
                                  color: selected
                                      ? AppColors.goldBright
                                      : AppColors.border,
                                ),
                                boxShadow:
                                    selected ? AppColors.cardShadow : null,
                              ),
                              child: Text(
                                label,
                                style: deskText.copyWith(
                                  fontSize: 12,
                                  fontWeight: selected
                                      ? FontWeight.w700
                                      : FontWeight.w500,
                                  color: selected
                                      ? Colors.white
                                      : AppColors.textSecondary,
                                ),
                              ),
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                  )),
              const SizedBox(height: 18),

              // 3. GST Invoice Ledger List
              Obx(() {
                if (controller.isLoading.value) {
                  return const Padding(
                      padding: EdgeInsets.all(40),
                      child: Center(child: CircularProgressIndicator()));
                }
                if (controller.invoices.isEmpty) {
                  return Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        DeskNote(
                            title: 'No tax invoices found',
                            description: controller.selectedFilter.value ==
                                    'all'
                                ? 'GST invoices and payment receipts appear here once service subscriptions are active.'
                                : 'No invoices found matching "${controller.selectedFilter.value}" status.'),
                        const SizedBox(height: 18),
                        DeskButton(
                            label: 'Refresh List',
                            secondary: true,
                            onPressed: () =>
                                controller.loadInvoices(refresh: true)),
                      ]);
                }
                return ListView.separated(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: controller.invoices.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 14),
                    itemBuilder: (context, index) {
                      final inv = controller.invoices[index];
                      final statusLower = inv.formattedStatus.toLowerCase();
                      final isApproved = statusLower.contains('approv') ||
                          statusLower.contains('paid');
                      final isCancelled = statusLower.contains('cancel') ||
                          statusLower.contains('reject');
                      final statusColor = isApproved
                          ? AppColors.success
                          : isCancelled
                              ? AppColors.error
                              : AppColors.warning;
                      final statusBg = isApproved
                          ? AppColors.successBg
                          : isCancelled
                              ? AppColors.errorBg
                              : AppColors.warningBg;

                      return DeskFadeSlideIn(
                        delay: Duration(milliseconds: 50 * index.clamp(0, 6)),
                        child: DeskAnimatedPress(
                          onTap: () => controller.showInvoiceDetails(inv),
                          child: InkWell(
                            onTap: () => controller.showInvoiceDetails(inv),
                            borderRadius: BorderRadius.circular(20),
                            child: Container(
                              padding: const EdgeInsets.all(18),
                              decoration: BoxDecoration(
                                color: AppColors.surface,
                                borderRadius: BorderRadius.circular(20),
                                border: Border.all(
                                    color: AppColors.brandGoldBorder,
                                    width: 1.2),
                                boxShadow: AppColors.cardShadow,
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    children: [
                                      DeskIconBadge.gold(
                                        icon: Icons.receipt_long_rounded,
                                        size: 38,
                                        iconSize: 19,
                                      ),
                                      const SizedBox(width: 12),
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              inv.invoiceNumber,
                                              style: const TextStyle(
                                                fontFamily: 'DeskSans',
                                                fontSize: 14.5,
                                                fontWeight: FontWeight.w700,
                                                color: AppColors.textHeading,
                                              ),
                                            ),
                                            const SizedBox(height: 2),
                                            Text(
                                              '${inv.planName} · ${inv.duration}',
                                              style: deskText.copyWith(
                                                fontSize: 12,
                                                color: AppColors.textSecondary,
                                              ),
                                              maxLines: 1,
                                              overflow: TextOverflow.ellipsis,
                                            ),
                                          ],
                                        ),
                                      ),
                                      Container(
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 10, vertical: 5),
                                        decoration: BoxDecoration(
                                          color: statusBg,
                                          borderRadius:
                                              BorderRadius.circular(20),
                                        ),
                                        child: Text(
                                          inv.formattedStatus,
                                          style: deskText.copyWith(
                                            fontSize: 11,
                                            fontWeight: FontWeight.w700,
                                            color: statusColor,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 14),
                                  const Divider(
                                      height: 1, color: AppColors.borderLight),
                                  const SizedBox(height: 12),
                                  Row(
                                    children: [
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              inv.formattedAmount,
                                              style: const TextStyle(
                                                fontFamily: 'DeskSans',
                                                fontSize: 17,
                                                fontWeight: FontWeight.w800,
                                                color: AppColors.textHeading,
                                              ),
                                            ),
                                            const SizedBox(height: 2),
                                            Text(
                                              'Incl. GST · ${inv.displayValidity}',
                                              style: deskText.copyWith(
                                                fontSize: 11,
                                                color: AppColors.textMuted,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      IconButton(
                                          tooltip: 'Preview',
                                          style: IconButton.styleFrom(
                                            backgroundColor:
                                                AppColors.primaryLight,
                                            foregroundColor: AppColors.primary,
                                          ),
                                          icon: const Icon(
                                              Icons.visibility_outlined,
                                              size: 18),
                                          onPressed: () => controller
                                              .showInvoicePreview(inv)),
                                      const SizedBox(width: 6),
                                      IconButton(
                                          tooltip: 'Download PDF',
                                          style: IconButton.styleFrom(
                                            backgroundColor: AppColors.goldLight,
                                            foregroundColor: AppColors.goldDark,
                                          ),
                                          icon: const Icon(
                                              Icons.download_rounded,
                                              size: 18),
                                          onPressed: () => controller
                                              .downloadInvoicePdf(inv)),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      );
                    });
              }),
            ]));
  }

  Widget _summaryPill(String label, int value) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.10),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.white.withValues(alpha: 0.14)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              label,
              style: deskText.copyWith(
                fontSize: 10,
                color: Colors.white.withValues(alpha: 0.72),
              ),
            ),
            const SizedBox(height: 2),
            DeskCountUp(
              value: value,
              style: const TextStyle(
                fontFamily: 'DeskSans',
                fontSize: 14,
                fontWeight: FontWeight.w700,
                color: AppColors.surface,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
