import 'package:flutter/material.dart';
import '../widgets/manage_category.dart';
import '../widgets/categories_body.dart';
import '../../../../../generated/l10n.dart';
import '../../manager/categories_cubit.dart';
import '../../manager/categories_states.dart';
import '../../../../../const/app_design.dart';
import 'package:surrah/const/icon_broken.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../../core/di/server_locator.dart';
import '../../../../../core/widgets/filter_body.dart';
import '../../../../../core/basic_widgets.dart/custom_top.dart';
import '../../../../../core/services/bottom_sheet_service.dart';
import '../../../../../core/widgets/custom_floating_button.dart';
import '../../../../../core/basic_widgets.dart/custom_text_form_field.dart';

class CategoriesView extends StatelessWidget {
  const CategoriesView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: getIt<CategoriesCubit>()..initialView(),
      child: const Scaffold(
        floatingActionButton: _AddButton(),
        body: Column(
          children: [
            _Top(),
            Expanded(child: CategoriesBody()),
          ],
        ),
      ),
    );
  }
}

class _Top extends StatelessWidget {
  const _Top();

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    return CustomTop(
      bottom: const _Search(),
      title: s.categoriesTitle,
      subtitle: s.categoriesSubtitle,
      actions: [
        AppBarAction(
          icon: IconBroken.Filter,
          onTap: () => showModalBottomSheet(
            context: context,
            builder: (_) => BlocProvider.value(
              value: CategoriesCubit.get(context),
              child: const _Filter(),
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.vertical(
                top: Radius.circular(AppDesign.radius),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _AddButton extends StatelessWidget {
  const _AddButton();

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CategoriesCubit, CategoriesStates>(
      builder: (context, state) {
        final cubit = CategoriesCubit.get(context);
        return CustomFloatingButton(
          isVisible: !(cubit.isSearching || cubit.isFiltering),
          onPressed: () => BottomSheetService.show(
            context,
            child: ManageCategory(),
            padding: null,
          ),
        );
      },
    );
  }
}

class _Search extends StatelessWidget {
  const _Search();

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CategoriesCubit, CategoriesStates>(
      builder: (context, state) {
        final cubit = CategoriesCubit.get(context);
        return MTextFormField(
          prefixIcon: IconBroken.Search,
          controller: cubit.searchController,
          hintText: S.of(context).searchCategoriesHint,
          suffixIcon: cubit.isSearching ? Icons.clear : null,
          suffixTap: () => cubit.searchCategories(query: null),
          onChanged: (value) => cubit.searchCategories(query: value),
          backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        );
      },
    );
  }
}

class _Filter extends StatelessWidget {
  const _Filter();

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CategoriesCubit, CategoriesStates>(
      builder: (context, state) {
        final cubit = CategoriesCubit.get(context);
        return FilterBody(
          showAllCategoriesType: true,
          isFiltering: cubit.isFiltering,
          clearFilter: cubit.clearFilter,
          selectedType: cubit.selectedType,
          applyFilter: cubit.filterCategories,
          onTypeChanged: cubit.changeSelectedType,
        );
      },
    );
  }
}
