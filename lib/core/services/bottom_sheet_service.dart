import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class BottomSheetService {
  BottomSheetService._();

  static Future<T?> show<T>(
    BuildContext context, {
    required Widget child,
    bool enableDrag = true,
    bool isDismissible = true,
    EdgeInsetsGeometry? padding,
  }) {
    return showModalBottomSheet<T>(
      context: context,
      useSafeArea: true,
      enableDrag: enableDrag,
      isScrollControlled: true,
      showDragHandle: enableDrag,
      isDismissible: isDismissible,
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(10.r)),
      ),
      builder: (sheetContext) => _SheetBody(padding: padding, child: child),
    );
  }
}

class _SheetBody extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry? padding;
  const _SheetBody({required this.child, required this.padding});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(padding: padding, child: child);
  }
}
