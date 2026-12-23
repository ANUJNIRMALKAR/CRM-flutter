import 'package:flutter/material.dart';
import '../themes/colors.dart';
import 'DeskAnimations.dart';
import 'desk_exact.dart';

class ComplianceStatus extends StatelessWidget {
  final String title;
  final String description;
  final String reference;
  final Color color;
  final IconData icon;
  const ComplianceStatus(
      {super.key,
      required this.title,
      required this.description,
      required this.reference,
      required this.color,
      required this.icon});

  @override
  Widget build(BuildContext context) => DeskFlipIn(
        child: DeskLiquidGoldBorder(
          borderRadius: 22,
          strokeWidth: 1.4,
          child: Container(
            decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: BorderRadius.circular(22),
                boxShadow: AppColors.elevatedShadow),
            clipBehavior: Clip.antiAlias,
            child: DeskShimmerSweep(
              sheenColor: AppColors.gold.withValues(alpha: 0.08),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Official top accent bar
                  Container(
                    height: 4,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [color, color.withValues(alpha: 0.55)],
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(18, 18, 18, 18),
                    child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(children: [
                            DeskSonarRing(
                              size: 58,
                              color: color,
                              child: Container(
                                width: 44,
                                height: 44,
                                decoration: BoxDecoration(
                                  color: color.withValues(alpha: 0.12),
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                    color: color.withValues(alpha: 0.35),
                                    width: 1.5,
                                  ),
                                ),
                                child: Icon(icon, color: color, size: 21),
                              ),
                            ),
                            const SizedBox(width: 10),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 8, vertical: 3),
                                decoration: BoxDecoration(
                                  color: color.withValues(alpha: 0.10),
                                  borderRadius: BorderRadius.circular(6),
                                ),
                                child: Text(
                                  'COMPLIANCE RECORD',
                                  style: deskText.copyWith(
                                    fontSize: 9,
                                    fontWeight: FontWeight.w700,
                                    color: color,
                                    letterSpacing: 0.7,
                                  ),
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(title,
                                  style: deskText.copyWith(
                                      fontSize: 17,
                                      color: AppColors.textHeading,
                                      fontWeight: FontWeight.w700)),
                            ],
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: AppColors.goldLight,
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(color: AppColors.goldBorder),
                          ),
                          child: const Icon(Icons.verified_outlined,
                              size: 18, color: AppColors.goldDark),
                        ),
                      ]),
                      const SizedBox(height: 12),
                      Text(description,
                          style: deskText.copyWith(
                              fontSize: 12.5,
                              color: AppColors.textSecondary,
                              height: 1.55)),
                      if (reference.isNotEmpty) ...[
                        const SizedBox(height: 14),
                        Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 12, vertical: 8),
                            decoration: BoxDecoration(
                                color: AppColors.scaffoldBackground,
                                borderRadius: BorderRadius.circular(10),
                                border: Border.all(
                                    color: AppColors.border, width: 1)),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                const Icon(Icons.tag_rounded,
                                    size: 14, color: AppColors.goldDark),
                                const SizedBox(width: 6),
                                Flexible(
                                  child: Text('Ref: $reference',
                                      style: deskText.copyWith(
                                          fontSize: 11.5,
                                          fontWeight: FontWeight.w600,
                                          color: AppColors.textHeading)),
                                ),
                              ],
                            )),
                      ],
                    ]),
              ),
            ],
          ),
        ),
        ),
      ),
      );
}

class ComplianceGroup extends StatelessWidget {
  final String title;
  final IconData icon;
  final List<Widget> children;
  const ComplianceGroup(
      {super.key,
      required this.title,
      required this.icon,
      required this.children});

  @override
  Widget build(BuildContext context) => DeskFadeSlideIn(
        delay: const Duration(milliseconds: 80),
        child: Container(
          padding: const EdgeInsets.fromLTRB(18, 17, 18, 8),
          decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: AppColors.brandGoldBorder, width: 1.2),
              boxShadow: AppColors.cardShadow),
          child:
              Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          Row(children: [
            DeskIconBadge.gold(icon: icon, size: 34, iconSize: 17),
            const SizedBox(width: 10),
            Expanded(
                child: Text(title,
                    style: deskText.copyWith(
                        fontSize: 13.5,
                        color: AppColors.textHeading,
                        fontWeight: FontWeight.w700))),
          ]),
          const SizedBox(height: 13),
          const Divider(height: 1, color: AppColors.borderLight),
          const SizedBox(height: 3),
          ...children,
        ]),
      ));
}

class ComplianceField extends StatelessWidget {
  final String label;
  final String value;
  const ComplianceField(this.label, this.value, {super.key});

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 11),
        child: LayoutBuilder(builder: (context, constraints) {
          final caption = Text(label,
              style: deskText.copyWith(
                  fontSize: 11, color: AppColors.textSecondary));
          final content = Text(value,
              style: deskText.copyWith(
                  fontSize: 13, fontWeight: FontWeight.w500, height: 1.5));
          if (constraints.maxWidth < 270 ||
              MediaQuery.textScalerOf(context).scale(13) > 17) {
            return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [caption, const SizedBox(height: 4), content]);
          }
          return Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Expanded(flex: 4, child: caption),
            const SizedBox(width: 14),
            Expanded(flex: 6, child: content),
          ]);
        }),
      );
}

class ComplianceDocumentTile extends StatelessWidget {
  final String title;
  final bool attached;
  final VoidCallback? onPreview;
  const ComplianceDocumentTile(
      {super.key, required this.title, required this.attached, this.onPreview});

  @override
  Widget build(BuildContext context) => Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Material(
          color: AppColors.scaffoldBackground,
          borderRadius: BorderRadius.circular(12),
          child: InkWell(
              onTap: attached ? onPreview : null,
              borderRadius: BorderRadius.circular(12),
              child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Row(children: [
                    const Icon(Icons.description_outlined,
                        color: AppColors.primary, size: 23),
                    const SizedBox(width: 12),
                    Expanded(
                        child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                          Text(title,
                              style: deskText.copyWith(
                                  fontSize: 12, fontWeight: FontWeight.w500)),
                          const SizedBox(height: 3),
                          Text(attached ? 'Tap to preview' : 'Not attached',
                              style: deskText.copyWith(
                                  fontSize: 10,
                                  color: AppColors.textSecondary)),
                        ])),
                    if (attached && onPreview != null) ...[
                      const SizedBox(width: 8),
                      const Icon(Icons.visibility_outlined,
                          size: 18, color: AppColors.primary),
                    ],
                  ])))));
}

/// Compact summary metric tile used in Quick-Fact Strips & Certificate Grids.
class DeskFactTile extends StatelessWidget {
  final String label;
  final String value;
  final IconData icon;
  final Color? accent;

  const DeskFactTile({
    super.key,
    required this.label,
    required this.value,
    required this.icon,
    this.accent,
  });

  @override
  Widget build(BuildContext context) {
    final c = accent ?? AppColors.brandGold;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 11),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: AppColors.brandGoldBorder, width: 1.1),
        boxShadow: AppColors.cardShadow,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, size: 14, color: c),
              const SizedBox(width: 5),
              Expanded(
                child: Text(
                  label.toUpperCase(),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: deskText.copyWith(
                    fontSize: 9.5,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textMuted,
                    letterSpacing: 0.5,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 5),
          Text(
            value,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: deskText.copyWith(
              fontSize: 13,
              fontWeight: FontWeight.w700,
              color: AppColors.textHeading,
            ),
          ),
        ],
      ),
    );
  }
}
