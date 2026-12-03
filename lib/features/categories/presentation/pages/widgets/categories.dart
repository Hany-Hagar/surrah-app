import 'package:flutter/material.dart';
import '../../../../../const/app_design.dart';
import '../../../data/models/category_model.dart';
import '../../../../../core/widgets/custom_text.dart';
import '../../../data/database/default_categories.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../core/extensions/category_extension.dart';
import '../../../../../core/basic_widgets.dart/custom_icon.dart';
import '../../../../../core/basic_widgets.dart/custom_list.dart';

class Categories extends StatelessWidget {
  final CategoryModel? selected;
  final List<CategoryModel> categories;
  final void Function(CategoryModel)? onTap;

  const Categories({
    super.key,
    this.onTap,
    this.selected,
    required this.categories,
  });

  @override
  Widget build(BuildContext context) {
    return CustomList<CategoryModel>(
      onTap: onTap,
      gap: AppDesign.gapping,
      items: DefaultCategories.all,
      emptyItem: CategoryModel.empty(),
      padding: EdgeInsets.all(AppDesign.padding),
      columnSpans: List.generate(categories.length, (index) => 8),
      itemBuilder: (_, category, _) =>
          _Item(category, isSelected: category == selected),
    );
  }
}

class _Item extends StatelessWidget {
  final bool isSelected;
  final CategoryModel category;
  const _Item(this.category, {required this.isSelected});

  @override
  Widget build(BuildContext context) {
    final color = Color(category.color);
    final card = Theme.of(context).cardColor;
    return Material(
      elevation: 3,
      shadowColor: Colors.black26,
      color: isSelected ? Color.lerp(card, color, .12) : card,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppDesign.radius),
        side: BorderSide(
          width: 1.5,
          color: isSelected ? color : Colors.transparent,
        ),
      ),
      child: _Content(category),
    );
  }
}

class _Content extends StatelessWidget {
  final CategoryModel category;
  const _Content(this.category);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: AppDesign.gapping+2),
      child: Column(
        spacing: 5.h,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CustomIcon(icon: category.getIcon(), color: Color(category.color)),
          CustomText(
            maxLines: 2,
            type: Type.header,
            text: category.name,
            size: category.getNameSize(),
          ),
        ],
      ),
    );
  }
}
