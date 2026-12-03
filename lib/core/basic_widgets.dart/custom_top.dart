import 'custom_icon.dart';
import 'custom_text.dart';
import '../../const/app_design.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AppBarAction {
  final Color? color;
  final IconData icon;
  final bool showBadge;
  final VoidCallback? onTap;

  const AppBarAction({
    required this.icon,
    this.color,
    this.onTap,
    this.showBadge = false,
  });
}

class CustomTop extends StatelessWidget {
  final String title;
  final Widget? bottom;
  final String? subtitle;
  final IconData? leading;
  final bool showIconBack;
  final VoidCallback? onLeadingTap;
  final List<AppBarAction> actions;

  const CustomTop({
    super.key,
    required this.title,
    this.bottom,
    this.leading,
    this.subtitle,
    this.onLeadingTap,
    this.showIconBack = false,
    this.actions = const [],
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsetsDirectional.all(
        12.w,
      ).copyWith(bottom: 14.h, top: MediaQuery.paddingOf(context).top),
      decoration: BoxDecoration(
        boxShadow: AppDesign.boxShadow,
        color: Theme.of(context).cardColor,
        borderRadius: bottom == null
            ? null
            : BorderRadius.vertical(bottom: Radius.circular(AppDesign.radius)),
      ),
      child: Column(
        spacing: 12.h,
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [_Header(this), ?bottom],
      ),
    );
  }
}

class _Header extends StatelessWidget {
  final CustomTop top;
  const _Header(this.top);

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme.onSurface;
    final starts = [
      if (top.showIconBack)
        (Icons.arrow_back_ios_new_rounded, () => Navigator.maybePop(context)),
      if (top.leading != null) (top.leading!, top.onLeadingTap),
    ];

    return Row(
      spacing: 12.w,
      children: [
        for (final (icon, onTap) in starts)
          CustomIcon(icon: icon, onTap: onTap, color: color),
        Expanded(child: _Titles(top.title, top.subtitle)),
        for (final a in top.actions)
          CustomIcon(
            icon: a.icon,
            onTap: a.onTap,
            color: a.color,
            showBadge: a.showBadge,
          ),
      ],
    );
  }
}

class _Titles extends StatelessWidget {
  final String title;
  final String? subtitle;
  const _Titles(this.title, this.subtitle);

  @override
  Widget build(BuildContext context) => Column(
    spacing: 2.h,
    mainAxisSize: MainAxisSize.min,
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      CustomText(
        maxLines: 1,
        text: title,
        size: 20.sp,
        type: Type.overMedium,
        overflow: TextOverflow.ellipsis,
      ),
      if (subtitle != null)
        CustomText(
          maxLines: 1,
          size: 13.sp,
          text: subtitle!,
          type: Type.overSmall,
          opacity: FontOpacity.medium,
          overflow: TextOverflow.ellipsis,
        ),
    ],
  );
}
