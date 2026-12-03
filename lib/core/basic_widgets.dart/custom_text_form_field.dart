import '../utils/styles.dart';
import '../utils/validators.dart';
import '../../const/app_design.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class MTextFormField extends StatelessWidget {
  final String? initialValue;
  final TextEditingController? controller;
  final TextEditingController? passwordController;

  final bool obscureText;
  final TextInputType? keyboardType;
  final int? minLines;
  final int? maxLines;
  final int? maxLength;
  final bool readOnly;
  final bool autocorrect;
  final TextInputAction? textInputAction;
  final Iterable<String>? autofillHints;

  final InputBorder? border;
  final double? borderRadius;
  final Color? backgroundColor;
  final EdgeInsets? padding;

  final String? hintText;
  final String? labelText;
  final TextStyle? inputStyle;
  final TextStyle? hintStyle;

  final IconData? prefixIcon;
  final VoidCallback? prefixTap;
  final IconData? suffixIcon;
  final VoidCallback? suffixTap;

  final VoidCallback? onTap;
  final FocusNode? focusNode;
  final ValueChanged<String?>? onChanged;
  final ValueChanged<String>? onFieldSubmitted;
  final FormFieldSetter<String>? onSaved;

  final TextAlign? textAlign;
  final String? Function(String?)? validator;

  const MTextFormField({
    super.key,
    this.initialValue,
    this.controller,
    this.passwordController,
    this.obscureText = false,
    this.keyboardType,
    this.minLines = 1,
    this.maxLines = 1,
    this.maxLength,
    this.readOnly = false,
    this.autocorrect = false,
    this.textInputAction,
    this.autofillHints,
    this.border,
    this.borderRadius,
    this.backgroundColor,
    this.padding,
    this.hintText,
    this.labelText,
    this.inputStyle,
    this.hintStyle,
    this.prefixIcon,
    this.prefixTap,
    this.suffixIcon,
    this.suffixTap,
    this.onTap,
    this.focusNode,
    this.onChanged,
    this.onFieldSubmitted,
    this.onSaved,
    this.textAlign,
    this.validator,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final isMultiline = (maxLines ?? 2) > 1;

    return TextFormField(
      initialValue: initialValue,
      controller: controller,
      focusNode: focusNode,
      onTap: onTap,
      onChanged: onChanged,
      onSaved: onSaved,
      onFieldSubmitted: onFieldSubmitted,
      obscureText: obscureText,
      keyboardType: keyboardType,
      maxLength: maxLength,
      readOnly: readOnly,
      autocorrect: autocorrect,
      textInputAction: textInputAction,
      minLines: minLines,
      maxLines: maxLines,
      autofillHints: autofillHints,
      textAlign: textAlign ?? TextAlign.start,
      textAlignVertical: TextAlignVertical.center,
      style: inputStyle ?? _FontStyle.input(context),
      cursorColor: colors.primary,
      validator:
          validator ??
          (value) => Validators.validate(
            keyboardType: keyboardType,
            value: value,
            confirmPasswordController: passwordController,
          ),
      onTapOutside: (_) => FocusScope.of(context).unfocus(),
      decoration: InputDecoration(
        isDense: false,
        constraints: isMultiline
            ? null
            : BoxConstraints(minHeight: AppDesign.controlHeight),
        filled: true,
        fillColor: backgroundColor ?? theme.cardColor,
        hintText: hintText,
        labelText: labelText,
        hintStyle: hintStyle ?? _FontStyle.hint(context),
        border: _border(context),
        enabledBorder: _border(context),
        focusedBorder: _border(context, width: 1.5, color: colors.primary),
        errorBorder: _border(context, color: colors.error),
        focusedErrorBorder: _border(context, width: 1.5, color: colors.error),
        prefixIcon: _icon(prefixIcon, prefixTap, isPrefix: true),
        suffixIcon: _icon(suffixIcon, suffixTap, isPrefix: false),
        prefixIconConstraints: BoxConstraints(minWidth: 30.w, minHeight: 0),
        suffixIconConstraints: BoxConstraints(minWidth: 30.w, minHeight: 0),
        contentPadding:
            padding ??
            EdgeInsetsDirectional.symmetric(
              horizontal: 12.w,
              vertical: isMultiline ? 12.h : 14.h,
            ),
        errorStyle: Styles.textStyle500.copyWith(
          color: colors.error,
          fontSize: 14.sp,
        ),
      ),
    );
  }

  InputBorder _border(BuildContext context, {Color? color, double width = 1}) {
    final side = BorderSide(
      width: width,
      color: color ?? Theme.of(context).colorScheme.outline,
    );

    return border?.copyWith(borderSide: side) ??
        OutlineInputBorder(
          borderRadius: BorderRadius.circular(borderRadius ?? AppDesign.radius),
          borderSide: side,
        );
  }

  Widget? _icon(IconData? icon, VoidCallback? onTap, {required bool isPrefix}) {
    if (icon == null) return null;

    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Padding(
        padding: EdgeInsetsDirectional.only(
          start: isPrefix ? 8.w : 4.w,
          end: isPrefix ? 4.w : 8.w,
        ),
        child: Icon(icon, size: 22.sp),
      ),
    );
  }
}

class _FontStyle {
  static TextStyle hint(BuildContext context) {
    return Styles.textStyle800.copyWith(
      color: Theme.of(context).hintColor,
      fontSize: 15.sp,
    );
  }

  static TextStyle input(BuildContext context) {
    return Styles.textStyle800.copyWith(
      color: Theme.of(context).colorScheme.onSurface,
      fontSize: 17.sp,
    );
  }
}
