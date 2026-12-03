import 'package:flutter/material.dart';
import '../../../../../const/app_design.dart';
import '../../../../../core/enums/category_type.dart';
import '../../../../iconPicker/data/database/icons.dart';
import '../../../../iconPicker/data/models/icon_model.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../core/basic_widgets.dart/custom_icon.dart';
import '../../../../../core/basic_widgets.dart/custom_list.dart';
import '../../../../../core/basic_widgets.dart/custom_text.dart';
import '../../../../../core/basic_widgets.dart/custom_toggle.dart';
import '../../../../../core/basic_widgets.dart/custom_text_form_field.dart';

class ManageCategory extends StatelessWidget {
  const ManageCategory({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 20.h,
      children: const [
        _Header(),
        _TypeToggle(),
        _Item(title: 'اسم التصنيف', child: _NameField()),
        _Item(
          padding: 0,
          title: 'الأيقونة', child: _IconsGrid()),
        _Item(title: 'اللون', child: _ColorsRow()),
      ],
    );
  }
}

class _Header extends StatelessWidget {
  const _Header();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CustomText(
                text: 'إضافة تصنيف جديد',
                size: 22.sp,
                type: Type.header,
              ),
              CustomText(
                text: 'بدون اسم بعد',
                size: 14.sp,
                type: Type.overSmall,
                opacity: FontOpacity.medium,
              ),
            ],
          ),
        ),
        CustomIcon(icon: iconsData.first.icon),
      ],
    );
  }
}

class _TypeToggle extends StatelessWidget {
  const _TypeToggle();

  @override
  Widget build(BuildContext context) {
    return CustomToggle<CategoriesType>(
      onChanged: (_) {},
      itemLabel: (e) => e.name,
      items: CategoriesType.values,
      selectedItem: CategoriesType.values.first,
    );
  }
}

class _NameField extends StatelessWidget {
  const _NameField();

  @override
  Widget build(BuildContext context) {
    return const MTextFormField(hintText: 'مثال: الطعام, المواصلات, الراتب');
  }
}

class _IconsGrid extends StatelessWidget {
  const _IconsGrid();

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 180.h,
      // End Padding
      padding: EdgeInsetsDirectional.only(end: AppDesign.padding),
      child: PrimaryScrollController(
        controller: ScrollController(),
        child: Scrollbar(
          thumbVisibility: true,
          child: CustomList<IconModel>(
            gap: 5,
            items: iconsData,
            padding: EdgeInsets.symmetric(horizontal: AppDesign.padding),
            emptyItem: iconsData.first,
            columnSpans: List.generate(iconsData.length, (_) => 3),
            itemBuilder: (_, item, _) =>
                Center(child: CustomIcon(icon: item.icon)),
          ),
        ),
      ),
    );
  }
}

class _ColorsRow extends StatelessWidget {
  const _ColorsRow();

  static const _colors = [
    Color(0xFFE2B33C),
    Color(0xFF2F6FDE),
    Color(0xFF1E8E5A),
    Color(0xFFD33B33),
    Color(0xFF7B4FD6),
    Color(0xFF1A1A1A),
  ];

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 14.w,
      runSpacing: 14.h,
      children: [for (final color in _colors) _ColorDot(color: color)],
    );
  }
}

class _ColorDot extends StatelessWidget {
  final Color color;
  const _ColorDot({required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 28.r,
      height: 28.r,
      decoration: BoxDecoration(color: color, shape: BoxShape.circle),
    );
  }
}

class _Item extends StatelessWidget {
  final String title;
  final Widget child;
  final double? padding;
  const _Item({required this.title, required this.child, this.padding});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: padding ?? AppDesign.padding),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 10.h,
        children: [
          CustomText(text: title, size: 16.sp, type: Type.overMedium),
          child,
        ],
      ),
    );
  }
}
