import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../themes/colors.dart';
import 'DeskAnimations.dart';

const deskText = TextStyle(
    fontFamily: 'DeskSans',
    fontSize: 14,
    fontWeight: FontWeight.w400,
    color: AppColors.textPrimary,
    height: 1.5,
    letterSpacing: 0);

String deskWrap(String value, int width) {
  return value.split('\n').map((paragraph) {
    final lines = <String>[];
    var line = '';
    for (final word in paragraph.split(' ')) {
      if (line.isNotEmpty && '$line $word'.length > width) {
        lines.add(line);
        line = word;
      } else {
        line = line.isEmpty ? word : '$line $word';
      }
    }
    lines.add(line);
    return lines.join('\n');
  }).join('\n');
}

String deskStatusLabel(String value) {
  final words = value
      .trim()
      .replaceAll('_', ' ')
      .split(RegExp(r'\s+'))
      .where((word) => word.isNotEmpty);
  return words
      .map((word) => '${word[0].toUpperCase()}${word.substring(1)}')
      .join(' ');
}

Future<void> deskPop(BuildContext context) async {
  FocusManager.instance.primaryFocus?.unfocus();
  final nav = Navigator.of(context);
  final rootNav = Navigator.of(context, rootNavigator: true);
  if (await nav.maybePop()) return;
  if (await rootNav.maybePop()) return;
  Get.back();
}

class DeskAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String group;
  final VoidCallback? onBack;
  final List<Widget>? actions;
  final bool dashboard;
  const DeskAppBar(
      {super.key,
      required this.group,
      this.onBack,
      this.actions,
      this.dashboard = false});
  @override
  Size get preferredSize => const Size.fromHeight(69);
  @override
  Widget build(BuildContext context) => AppBar(
        automaticallyImplyLeading: false,
        toolbarHeight: 68,
        backgroundColor: AppColors.surface,
        surfaceTintColor: Colors.transparent,
        titleSpacing: 0,
        leadingWidth: 72,
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Container(height: 1, color: AppColors.borderLight),
        ),
        leading: Padding(
            padding:
                const EdgeInsets.only(left: 14, top: 6, bottom: 6, right: 6),
            child: dashboard
                ? Image.asset('assets/system/logo_icon.png',
                    fit: BoxFit.contain)
                : Material(
                    color: AppColors.surfaceElevated,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(13),
                      side: const BorderSide(
                          color: AppColors.border, width: 1.1),
                    ),
                    clipBehavior: Clip.antiAlias,
                    child: InkWell(
                        borderRadius: BorderRadius.circular(13),
                        onTap: () {
                          if (onBack != null) {
                            FocusManager.instance.primaryFocus?.unfocus();
                            onBack!();
                          } else {
                            deskPop(context);
                          }
                        },
                        child: const SizedBox(
                            width: 44,
                            height: 44,
                            child: Center(
                                child: Icon(Icons.arrow_back_ios_new_rounded,
                                    color: AppColors.textHeading, size: 17)))))),
        title: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('CRM',
                  style: TextStyle(
                      fontFamily: 'DeskSans',
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                      color: AppColors.textHeading,
                      letterSpacing: 0.2)),
              const SizedBox(height: 1),
              Text('CLIENT PORTAL · ${group.toUpperCase()}',
                  style: const TextStyle(
                      fontFamily: 'DeskSans',
                      fontSize: 8.5,
                      fontWeight: FontWeight.w600,
                      color: AppColors.brandGold,
                      letterSpacing: 0.5)),
            ]),
        actions: [
          ...?actions,
          const SizedBox(width: 18)
        ],
      );
}

class DeskBody extends StatelessWidget {
  final List<Widget> children;
  final Future<void> Function()? onRefresh;
  final bool safeTop;
  const DeskBody(
      {super.key,
      required this.children,
      this.onRefresh,
      this.safeTop = false});
  @override
  Widget build(BuildContext context) {
    final scroll = SingleChildScrollView(
        physics: const AlwaysScrollableScrollPhysics(
            parent: BouncingScrollPhysics()),
        child: Center(
            child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 640),
                child: Padding(
                    padding: const EdgeInsets.fromLTRB(24, 22, 24, 40),
                    child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: children)))));
    return SafeArea(
        top: safeTop,
        child: DeskRibbonBackdrop(
          child: onRefresh == null
              ? scroll
              : RefreshIndicator(
                  color: AppColors.primary,
                  onRefresh: onRefresh!,
                  child: scroll),
        ));
  }
}

class DeskNote extends StatelessWidget {
  final String title;
  final String description;
  final Color color;
  final IconData icon;
  const DeskNote(
      {super.key,
      required this.title,
      required this.description,
      this.color = AppColors.primary,
      this.icon = Icons.north_east_rounded});
  @override
  Widget build(BuildContext context) => DeskFadeSlideIn(
        child: Container(
          constraints:
              BoxConstraints(minHeight: 94 + (description.length ~/ 34) * 21.0),
          padding: const EdgeInsets.fromLTRB(18, 17, 18, 14),
          decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: color.withValues(alpha: 0.25)),
              boxShadow: AppColors.cardShadow),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Row(children: [
              Container(
                  width: 38,
                  height: 38,
                  decoration: BoxDecoration(
                      color: color.withValues(alpha: 0.10),
                      borderRadius: BorderRadius.circular(12)),
                  child: Icon(icon, size: 20, color: color)),
              const SizedBox(width: 13),
              Expanded(
                  child: Text(title,
                      style: deskText.copyWith(
                          fontSize: 15,
                          color: color,
                          fontWeight: FontWeight.w700)))
            ]),
            const SizedBox(height: 12),
            Text(deskWrap(description, 38),
                style: deskText.copyWith(
                    fontSize: 13, color: AppColors.textSecondary, height: 1.62)),
          ]),
        ),
      );
}

class DeskSection extends StatelessWidget {
  final String title;
  const DeskSection(this.title, {super.key});
  @override
  Widget build(BuildContext context) => Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(children: [
        Container(
            width: 4,
            height: 16,
            decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [AppColors.primary, AppColors.accent],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
                borderRadius: BorderRadius.circular(2))),
        const SizedBox(width: 10),
        Expanded(
            child: Text(title.toUpperCase(),
                style: deskText.copyWith(
                    fontSize: 10.5,
                    color: AppColors.textSecondary,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 0.5)))
      ]));
}

class DeskRow extends StatelessWidget {
  final String title;
  final String? subtitle;
  final IconData icon;
  final VoidCallback? onTap;
  final Widget? trailing;
  const DeskRow(
      {super.key,
      required this.title,
      this.subtitle,
      this.icon = Icons.north_east_rounded,
      this.onTap,
      this.trailing});
  @override
  Widget build(BuildContext context) => DeskAnimatedPress(
        onTap: onTap,
        child: Container(
            decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: AppColors.border, width: 1.2),
                boxShadow: AppColors.cardShadow),
            child: Material(
                color: Colors.transparent,
                borderRadius: BorderRadius.circular(20),
                child: InkWell(
                    onTap: onTap,
                    borderRadius: BorderRadius.circular(20),
                    child: ConstrainedBox(
                        constraints: const BoxConstraints(minHeight: 82),
                        child: Padding(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 16, vertical: 16),
                            child: Row(children: [
                              Container(
                                  width: 44,
                                  height: 44,
                                  decoration: BoxDecoration(
                                      color: AppColors.cardBlue,
                                      borderRadius: BorderRadius.circular(14)),
                                  child: Icon(icon,
                                      color: AppColors.primary, size: 22)),
                              const SizedBox(width: 14),
                              Expanded(
                                  child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                    Text(title,
                                        style: deskText.copyWith(
                                            fontWeight: FontWeight.w600)),
                                    if (subtitle != null &&
                                        subtitle!.isNotEmpty) ...[
                                      const SizedBox(height: 3),
                                      Text(subtitle!,
                                          style: deskText.copyWith(
                                              fontSize: 11.5,
                                              color: AppColors.textSecondary,
                                              height: 1.45))
                                    ],
                                  ])),
                              const SizedBox(width: 8),
                              trailing ??
                                  const Icon(Icons.chevron_right_rounded,
                                      color: Color(0xFF8894AB), size: 20),
                            ])))))),
      );
}

class DeskAttachmentAction extends StatelessWidget {
  final VoidCallback onPressed;
  const DeskAttachmentAction({super.key, required this.onPressed});

  @override
  Widget build(BuildContext context) => Align(
      alignment: Alignment.centerRight,
      child: TextButton(
          onPressed: onPressed,
          style: TextButton.styleFrom(
              foregroundColor: AppColors.primary,
              backgroundColor: AppColors.primaryLight,
              minimumSize: const Size(0, 44),
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10))),
          child: Row(mainAxisSize: MainAxisSize.min, children: [
            const Icon(Icons.attach_file_rounded, size: 16),
            const SizedBox(width: 6),
            Flexible(
                child: Text('View attachment',
                    style: deskText.copyWith(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: AppColors.primary))),
            const SizedBox(width: 8),
            const Icon(Icons.arrow_forward_rounded, size: 17),
          ])));
}

class DeskMessageCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final String message;
  final VoidCallback? onAttachment;
  const DeskMessageCard(
      {super.key,
      required this.title,
      required this.subtitle,
      required this.message,
      this.onAttachment});

  @override
  Widget build(BuildContext context) => Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: AppColors.brandGoldBorder, width: 1.2)),
      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                  color: AppColors.primaryLight,
                  borderRadius: BorderRadius.circular(11)),
              child: const Icon(Icons.article_outlined,
                  size: 19, color: AppColors.primary)),
          const SizedBox(width: 12),
          Expanded(
              child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                Text(title,
                    style: deskText.copyWith(fontWeight: FontWeight.w600)),
                const SizedBox(height: 4),
                Text(subtitle,
                    style: deskText.copyWith(
                        fontSize: 11, color: AppColors.textSecondary)),
              ])),
        ]),
        const SizedBox(height: 16),
        Text(message,
            style: deskText.copyWith(
                fontSize: 13, color: AppColors.textSecondary, height: 1.6)),
        if (onAttachment != null) ...[
          const SizedBox(height: 14),
          const Divider(height: 1, color: AppColors.borderLight),
          const SizedBox(height: 10),
          DeskAttachmentAction(onPressed: onAttachment!),
        ],
      ]));
}

class DeskButton extends StatelessWidget {
  final String label;
  final IconData? icon;
  final VoidCallback? onPressed;
  final bool secondary;
  final bool loading;
  final bool positive;
  final bool goldBorder;
  final Color? borderColor;
  const DeskButton(
      {super.key,
      required this.label,
      this.icon,
      this.onPressed,
      this.secondary = false,
      this.loading = false,
      this.positive = false,
      this.goldBorder = false,
      this.borderColor});
  @override
  Widget build(BuildContext context) {
    final activeGradient = positive
        ? AppColors.actionGreenGradient
        : AppColors.primaryGradient;
    final shadowColor =
        positive ? AppColors.actionGreen : AppColors.primary;
    final resolvedBorderColor = borderColor ??
        (goldBorder ? AppColors.gold : (secondary ? AppColors.border : null));

    return DeskAnimatedPress(
      onTap: onPressed,
      pressedScale: 0.98,
      child: Container(
          decoration:
              BoxDecoration(borderRadius: BorderRadius.circular(14), boxShadow: [
            if (!secondary && onPressed != null)
              BoxShadow(
                color: shadowColor.withValues(alpha: 0.26),
                blurRadius: 16,
                offset: const Offset(0, 6),
              )
          ]),
          child: Material(
              color: secondary
                  ? AppColors.surfaceElevated
                  : onPressed == null
                      ? AppColors.surfaceSecondary
                      : Colors.transparent,
              borderRadius: BorderRadius.circular(14),
              clipBehavior: Clip.antiAlias,
              child: Ink(
                  decoration: BoxDecoration(
                      gradient: !secondary && onPressed != null
                          ? activeGradient
                          : null,
                      borderRadius: BorderRadius.circular(14),
                      border: resolvedBorderColor != null
                          ? Border.all(
                              color: resolvedBorderColor,
                              width: (borderColor != null || goldBorder)
                                  ? 1.5
                                  : 1.2)
                          : null),
                  child: InkWell(
                      onTap: onPressed,
                      child: ConstrainedBox(
                          constraints: const BoxConstraints(minHeight: 52),
                          child: Padding(
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 20, vertical: 13),
                              child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      if (icon != null) ...[
                                        Icon(icon,
                                            size: 20,
                                            color: secondary || onPressed == null
                                                ? (borderColor ??
                                                    AppColors.primary)
                                                : Colors.white),
                                        const SizedBox(width: 10),
                                      ],
                                      Flexible(
                                          child: Text(label,
                                              textAlign: TextAlign.center,
                                              style: deskText.copyWith(
                                                  fontSize: 15,
                                                  fontWeight: FontWeight.w600,
                                                  letterSpacing: 0.1,
                                                  color: secondary ||
                                                          onPressed == null
                                                      ? AppColors.textPrimary
                                                      : Colors.white))),
                                      const SizedBox(width: 8),
                                      AnimatedSwitcher(
                                        duration:
                                            const Duration(milliseconds: 200),
                                        child: loading
                                            ? SizedBox(
                                                key: const ValueKey('loading'),
                                                width: 18,
                                                height: 18,
                                                child:
                                                    CircularProgressIndicator(
                                                        strokeWidth: 2,
                                                        color: secondary
                                                            ? (borderColor ??
                                                                AppColors
                                                                    .primary)
                                                            : Colors.white))
                                            : Icon(Icons.arrow_forward_rounded,
                                                key: const ValueKey('arrow'),
                                                size: 18,
                                                color: secondary ||
                                                        onPressed == null
                                                    ? (borderColor ??
                                                        AppColors.primary)
                                                    : Colors.white
                                                        .withValues(alpha: 0.9)),
                                      ),
                                    ]))))))),
      );
  }
}

class DeskInputMarker extends StatelessWidget {
  const DeskInputMarker({super.key});
  @override
  Widget build(BuildContext context) => const SizedBox(
      width: 32,
      child: Center(
          child: DecoratedBox(
              decoration: BoxDecoration(
                  color: AppColors.brandGold,
                  borderRadius: BorderRadius.all(Radius.circular(3))),
              child: SizedBox(width: 6, height: 17))));
}

InputDecoration deskInputDecoration(
        {String? hintText,
        Widget? suffixIcon,
        bool enabled = true,
        String? errorText,
        Widget? prefixIcon}) =>
    InputDecoration(
      hintText: hintText,
      suffixIcon: suffixIcon,
      enabled: enabled,
      errorText: errorText,
      prefixIcon: prefixIcon ?? const DeskInputMarker(),
      prefixIconConstraints: const BoxConstraints(minWidth: 32, minHeight: 32),
      filled: true,
      fillColor: enabled ? AppColors.inputBg : AppColors.surfaceSecondary,
      hoverColor: AppColors.brandGold.withValues(alpha: 0.06),
      isDense: true,
      contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 16),
      hintStyle:
          deskText.copyWith(fontSize: 14, color: AppColors.textMuted),
      border: const OutlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(14)),
          borderSide: BorderSide(color: AppColors.border)),
      enabledBorder: const OutlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(14)),
          borderSide: BorderSide(color: AppColors.border)),
      disabledBorder: const OutlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(14)),
          borderSide: BorderSide(color: AppColors.border)),
      focusedBorder: const OutlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(14)),
          borderSide: BorderSide(color: AppColors.brandGold, width: 1.9)),
      errorBorder: const OutlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(14)),
          borderSide: BorderSide(color: AppColors.error)),
    );

class DeskLabel extends StatelessWidget {
  final String text;
  const DeskLabel(this.text, {super.key});
  @override
  Widget build(BuildContext context) => Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Text(text,
          style: deskText.copyWith(
              fontSize: 12,
              height: 1.25,
              color: AppColors.textSecondary,
              fontWeight: FontWeight.w600)));
}

class DeskRecord extends StatelessWidget {
  final String label;
  final String value;
  const DeskRecord(this.label, this.value, {super.key});
  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.fromLTRB(4, 10, 4, 20),
        margin: const EdgeInsets.only(bottom: 8),
        decoration: const BoxDecoration(
            border: Border(bottom: BorderSide(color: AppColors.border))),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(label,
              style: deskText.copyWith(
                  fontSize: 11,
                  color: AppColors.textSecondary,
                  fontWeight: FontWeight.w600)),
          const SizedBox(height: 8),
          Text(value, style: deskText),
        ]),
      );
}

class DeskUpload extends StatelessWidget {
  final String title;
  final bool attached;
  final VoidCallback? onTap;
  final VoidCallback? onPreview;
  final String hint;
  const DeskUpload(
      {super.key,
      required this.title,
      required this.onTap,
      this.onPreview,
      this.attached = false,
      this.hint = 'PDF / JPG · up to 5 MB'});
  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
            color: AppColors.surface,
            border: Border.all(color: AppColors.border),
            borderRadius: BorderRadius.circular(20)),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(children: [
            Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                    color: AppColors.primaryLight,
                    borderRadius: BorderRadius.circular(13)),
                child: Icon(
                    attached ? Icons.check_rounded : Icons.arrow_upward_rounded,
                    color: AppColors.primary,
                    size: 23)),
            const SizedBox(width: 14),
            Expanded(
                child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                  Text(title,
                      style: deskText.copyWith(
                          fontSize: 13, fontWeight: FontWeight.w600)),
                  const SizedBox(height: 4),
                  Text(attached ? 'Document attached' : hint,
                      style: deskText.copyWith(
                          fontSize: 10, color: AppColors.textSecondary)),
                ]))
          ]),
          const SizedBox(height: 15),
          Wrap(spacing: 8, runSpacing: 8, children: [
            InkWell(
                onTap: onTap,
                borderRadius: BorderRadius.circular(8),
                child: Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                        color: AppColors.primaryLight,
                        borderRadius: BorderRadius.circular(8)),
                    child: Text(
                        attached
                            ? 'Replace · Camera / Gallery'
                            : 'Camera / Gallery',
                        style: deskText.copyWith(
                            fontSize: 11,
                            color: AppColors.primary,
                            fontWeight: FontWeight.w600)))),
            if (attached && onPreview != null)
              TextButton(onPressed: onPreview, child: const Text('Preview')),
          ]),
        ]),
      );
}

class DeskSheetContent extends StatelessWidget {
  final String title;
  final String? subtitle;
  final List<Widget> children;
  const DeskSheetContent(
      {super.key, required this.title, this.subtitle, required this.children});
  @override
  Widget build(BuildContext context) => Container(
        decoration: const BoxDecoration(
            color: AppColors.scaffoldBackground,
            borderRadius: BorderRadius.vertical(top: Radius.circular(28))),
        child: SafeArea(
            top: false,
            child: ConstrainedBox(
                constraints: BoxConstraints(
                    maxHeight: MediaQuery.sizeOf(context).height * 0.9),
                child: SingleChildScrollView(
                    padding: const EdgeInsets.fromLTRB(24, 15, 24, 32),
                    child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Center(
                              child: Container(
                                  width: 46,
                                  height: 4,
                                  decoration: BoxDecoration(
                                      color: AppColors.border,
                                      borderRadius: BorderRadius.circular(2)))),
                          const SizedBox(height: 23),
                          DeskHero(title: title, subtitle: subtitle),
                          const SizedBox(height: 25),
                          ...children,
                        ])))),
      );
}

/// Compact, unboxed page heading shared by screens and dialogs.
/// The legacy name keeps existing callers compatible without a hero card.
class DeskHero extends StatelessWidget {
  final String title;
  final String? subtitle;
  final String eyebrow;
  final Widget? trailing;

  const DeskHero(
      {super.key,
      required this.title,
      this.subtitle,
      this.eyebrow = 'TRADING / RESEARCH DESK',
      this.trailing});

  @override
  Widget build(BuildContext context) => Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title,
              style: deskText.copyWith(
                  fontSize: 21,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textHeading,
                  letterSpacing: -0.35,
                  height: 1.25)),
          if (subtitle != null && subtitle!.isNotEmpty) ...[
            const SizedBox(height: 5),
            Text(subtitle!,
                style: deskText.copyWith(
                    fontSize: 12.5, color: AppColors.textSecondary, height: 1.5)),
          ],
          const SizedBox(height: 10),
          const DeskGoldAccentBar(width: 42, height: 3.5),
          if (trailing != null) ...[const SizedBox(height: 10), trailing!],
        ],
      );
}

class DeskCard extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry padding;
  final EdgeInsetsGeometry? margin;
  final Color? color;
  final double borderRadius;
  final bool showShadow;
  final Border? border;

  const DeskCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(22),
    this.margin,
    this.color = AppColors.surface,
    this.borderRadius = 22,
    this.showShadow = true,
    this.border,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: margin,
      padding: padding,
      decoration: BoxDecoration(
        color: color ?? AppColors.surface,
        borderRadius: BorderRadius.circular(borderRadius),
        border: border ?? Border.all(color: AppColors.brandGoldBorder, width: 1.2),
        boxShadow: showShadow ? AppColors.cardShadow : null,
      ),
      child: child,
    );
  }
}

class DeskCardHeader extends StatelessWidget {
  final String title;
  final String? subtitle;
  final IconData? icon;
  final Color? iconColor;
  final Color? iconBgColor;
  final Widget? trailing;

  const DeskCardHeader({
    super.key,
    required this.title,
    this.subtitle,
    this.icon,
    this.iconColor,
    this.iconBgColor,
    this.trailing,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        if (icon != null) ...[
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: iconBgColor ?? AppColors.primaryLight,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              icon,
              size: 20,
              color: iconColor ?? AppColors.primary,
            ),
          ),
          const SizedBox(width: 14),
        ],
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: deskText.copyWith(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textHeading,
                  letterSpacing: -0.2,
                ),
              ),
              if (subtitle != null && subtitle!.isNotEmpty) ...[
                const SizedBox(height: 3),
                Text(
                  subtitle!,
                  style: deskText.copyWith(
                    fontSize: 12,
                    color: AppColors.textSecondary,
                    height: 1.4,
                  ),
                ),
              ],
            ],
          ),
        ),
        if (trailing != null) trailing!,
      ],
    );
  }
}

/// Soft-tinted rounded-square icon badge (inspired by reference UI).
class DeskIconBadge extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final Color backgroundColor;
  final double size;
  final double iconSize;
  final double radius;

  const DeskIconBadge({
    super.key,
    required this.icon,
    this.iconColor = AppColors.primary,
    this.backgroundColor = AppColors.primaryLight,
    this.size = 40,
    this.iconSize = 20,
    this.radius = 12,
  });

  factory DeskIconBadge.gold({
    Key? key,
    required IconData icon,
    double size = 40,
    double iconSize = 20,
  }) =>
      DeskIconBadge(
        key: key,
        icon: icon,
        iconColor: AppColors.goldDark,
        backgroundColor: AppColors.goldLight,
        size: size,
        iconSize: iconSize,
      );

  factory DeskIconBadge.green({
    Key? key,
    required IconData icon,
    double size = 40,
    double iconSize = 20,
  }) =>
      DeskIconBadge(
        key: key,
        icon: icon,
        iconColor: AppColors.success,
        backgroundColor: AppColors.successBg,
        size: size,
        iconSize: iconSize,
      );

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(radius),
      ),
      child: Center(
        child: Icon(icon, size: iconSize, color: iconColor),
      ),
    );
  }
}

/// Animated sliding pill segmented tab switcher (reference UI style).
class DeskSegmentedTabs extends StatelessWidget {
  final List<String> labels;
  final List<IconData>? icons;
  final int selectedIndex;
  final ValueChanged<int> onChanged;

  const DeskSegmentedTabs({
    super.key,
    required this.labels,
    this.icons,
    required this.selectedIndex,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(30),
        border: Border.all(color: AppColors.border, width: 1.2),
        boxShadow: AppColors.cardShadow,
      ),
      child: Row(
        children: List.generate(labels.length, (i) {
          final active = i == selectedIndex;
          return Expanded(
            child: GestureDetector(
              onTap: () => onChanged(i),
              behavior: HitTestBehavior.opaque,
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 240),
                curve: Curves.easeOutCubic,
                padding:
                    const EdgeInsets.symmetric(vertical: 11, horizontal: 12),
                decoration: BoxDecoration(
                  gradient: active ? AppColors.primaryGradient : null,
                  borderRadius: BorderRadius.circular(26),
                  boxShadow: active
                      ? [
                          BoxShadow(
                            color: AppColors.primary.withValues(alpha: 0.22),
                            blurRadius: 10,
                            offset: const Offset(0, 3),
                          )
                        ]
                      : null,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    if (icons != null && i < icons!.length) ...[
                      Icon(
                        icons![i],
                        size: 16,
                        color: active ? Colors.white : AppColors.textSecondary,
                      ),
                      const SizedBox(width: 6),
                    ],
                    Flexible(
                      child: Text(
                        labels[i],
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontFamily: 'DeskSans',
                          fontSize: 13,
                          fontWeight: active ? FontWeight.w700 : FontWeight.w500,
                          color: active ? Colors.white : AppColors.textSecondary,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        }),
      ),
    );
  }
}

