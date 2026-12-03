import '../utils/styles.dart';
import 'package:flutter/material.dart';


class CustomText extends StatelessWidget {
  final String text;
  final Type? type;
  final double size;
  final Color? color;
  final FontOpacity? opacity;
  final double? height;
  final int? maxLines;
  final TextOverflow? overflow;
  final TextAlign? textAlign;
  final double? letterSpacing;
  const CustomText({
    super.key,
    required this.text,
    required this.size,
    this.color,
    this.type,
    this.opacity,
    this.height,
    this.maxLines,
    this.overflow,
    this.textAlign,
    this.letterSpacing,
  });

  @override
  Widget build(BuildContext context) {
    final base = color ?? Theme.of(context).colorScheme.onSurface;
    return Text(
      text,
      textAlign: textAlign,
      maxLines: maxLines,
      overflow: overflow,
      style: _style(type ?? Type.medium).copyWith(
        fontSize: size,
        height: height,
        letterSpacing: letterSpacing,
        color: base.withValues(alpha: _alpha(opacity ?? FontOpacity.high)),
      ),
    );
  }
}

enum Type { header, overMedium, medium, overSmall, small }

enum FontOpacity { high, medium, overLow, low }

TextStyle _style(Type type) => switch (type) {
  Type.header => Styles.textStyle800,
  Type.overMedium => Styles.textStyle700,
  Type.medium => Styles.textStyle600,
  Type.overSmall => Styles.textStyle400,
  Type.small => Styles.textStyle100,
};

double _alpha(FontOpacity o) => switch (o) {
  FontOpacity.high => 1,
  FontOpacity.medium => 0.7,
  FontOpacity.overLow => 0.4,
  FontOpacity.low => 0.2,
};
