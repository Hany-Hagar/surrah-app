import '../../const/app_design.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomIcon extends StatelessWidget {
  final IconData icon;
  final bool showBadge;
  final double? radius;
  final Color? color;
  final VoidCallback? onTap;

  const CustomIcon({
    super.key,
    this.onTap,
    this.radius,
    this.color,
    required this.icon,
    this.showBadge = false,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final color = this.color ?? scheme.primary;
    final borderRadius = BorderRadius.circular(AppDesign.radius);
    return Badge(
      smallSize: 10.w,
      isLabelVisible: showBadge,
      backgroundColor: scheme.error,
      offset: Offset(-2.w, 2.h),
      child: Material(
        color: color.withValues(alpha: 0.12),
        borderRadius: borderRadius,
        child: InkWell(
          onTap: onTap,
          borderRadius: borderRadius,
          child: SizedBox.square(
            dimension: 42.w,
            child: Icon(icon, size: 22.sp, color: color),
          ),
        ),
      ),
    );
  }
}
