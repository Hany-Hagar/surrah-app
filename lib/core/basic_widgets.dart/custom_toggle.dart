import 'custom_text.dart';
import '../../const/app_design.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomToggle<T> extends StatelessWidget {
  final List<T> items;
  final T selectedItem;
  final ValueChanged<T> onChanged;
  final String Function(T item) itemLabel;

  const CustomToggle({
    super.key,
    required this.items,
    required this.selectedItem,
    required this.onChanged,
    required this.itemLabel,
  });

  static double get _padding => 8.r;
  static double get _outerRadius => AppDesign.radius ;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Container(
      height: AppDesign.controlHeight,
      padding: EdgeInsets.all(_padding),
      decoration: BoxDecoration(
        color: scheme.outlineVariant.withValues(alpha: 0.6),
        borderRadius: BorderRadius.circular(_outerRadius),
      ),
      child: Stack(
        children: [
          _Indicator(
            count: items.length,
            index: items.indexOf(selectedItem),
            radius: AppDesign.radius,
          ),
          Row(
            children: [
              for (final item in items)
                Expanded(
                  child: _Option(
                    label: itemLabel(item),
                    isSelected: item == selectedItem,
                    onTap: () => onChanged(item),
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}

class _Indicator extends StatelessWidget {
  final int count;
  final int index;
  final double radius;

  const _Indicator({
    required this.count,
    required this.index,
    required this.radius,
  });

  double get _x => count > 1 ? -1 + index * 2 / (count - 1) : 0.0;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final isDark = theme.brightness == Brightness.dark;

    return AnimatedAlign(
      duration: const Duration(milliseconds: 250),
      curve: Curves.easeInOut,
      alignment: AlignmentDirectional(_x, 0),
      child: FractionallySizedBox(
        widthFactor: 1 / count,
        heightFactor: 1,
        child: DecoratedBox(
          decoration: BoxDecoration(
            color: scheme.secondary,
            borderRadius: BorderRadius.circular(radius),
            boxShadow: [
              BoxShadow(
                color: isDark
                    ? Colors.black.withValues(alpha: 0.35)
                    : scheme.secondary.withValues(alpha: 0.35),
                blurRadius: 8,
                offset: const Offset(0, 2),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Option extends StatelessWidget {
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const _Option({
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: Center(
        child: CustomText(
          text: label,
          size: 14.sp,
          type: Type.overMedium,
          color: isSelected ? theme.colorScheme.onSecondary : theme.hintColor,
        ),
      ),
    );
  }
}