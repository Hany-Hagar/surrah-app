import 'custom_text.dart';
import 'package:lottie/lottie.dart';
import '../../const/app_design.dart';
import 'package:flutter/material.dart';
import 'package:mosaic_grid/mosaic_grid.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomList<T> extends StatelessWidget {
  final T emptyItem;
  final double gap;
  final List<T> items;
  final Widget? header;
  final bool isLoading;
  final bool isFailure;
  final bool shrinkWrap;
  final ScrollPhysics? physics;
  final int loadingCount;
  final EdgeInsets padding;
  final void Function(T item)? onTap;
  final List<int> columnSpans;
  final Widget Function(BuildContext context, T item, int index) itemBuilder;

  const CustomList({
    super.key,
    required this.items,
    required this.emptyItem,
    required this.itemBuilder,
    this.onTap,
    this.header,
    this.physics,
    this.gap = 12,
    this.loadingCount = 6,
    this.isLoading = false,
    this.isFailure = false,
    this.shrinkWrap = false,
    this.columnSpans = const [6],
    this.padding = EdgeInsets.zero,
  });

  @override
  Widget build(BuildContext context) => items.isEmpty && !isLoading
      ? _StateView(isFailure: isFailure)
      : _Items<T>(list: this);
}

class _StateView extends StatelessWidget {
  final bool isFailure;
  const _StateView({required this.isFailure});

  @override
  Widget build(BuildContext context) {
    final (lottie, message) = isFailure
        ? (AppDesign.failureLottie, 'حدث خطأ أثناء تحميل البيانات')
        : (AppDesign.emptyLottie, 'لا توجد بيانات لعرضها حاليًا');

    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Lottie.asset(lottie, width: MediaQuery.sizeOf(context).width),
        Transform.translate(
          offset: Offset(0, -30.h),
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 20.w),
            child: CustomText(
              size: 18.sp,
              maxLines: 6,
              type: Type.overMedium,
              textAlign: TextAlign.center,
              text: message,
            ),
          ),
        ),
      ],
    );
  }
}

class _Items<T> extends StatelessWidget {
  final CustomList<T> list;
  const _Items({required this.list});

  @override
  Widget build(BuildContext context) {
    final data = list.isLoading
        ? List<T>.filled(list.loadingCount, list.emptyItem)
        : list.items;

    return Skeletonizer(
      enabled: list.isLoading,
      child: MosaicGrid.builder(
        shrinkWrap: list.shrinkWrap,
        physics: list.physics,
        rowGap: list.gap.h,
        header: list.header,
        padding: list.padding,
        columnGap: list.gap.w,
        itemCount: data.length,
        columns: const MosaicColumns.count(24),
        columnSpan: (i) => list.columnSpans[i % list.columnSpans.length],
        layout: const MosaicLayout.rows(fit: MosaicRowFit.stretch),
        itemBuilder: (context, i) => GestureDetector(
          onTap: list.isLoading || list.onTap == null
              ? null
              : () => list.onTap!(data[i]),
          child: list.itemBuilder(context, data[i], i),
        ),
      ),
    );
  }
}
