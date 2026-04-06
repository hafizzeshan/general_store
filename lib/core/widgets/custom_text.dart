import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class CustomText extends StatelessWidget {
  final String text;
  final double? fontSize;
  final FontWeight? fontWeight;
  final Color? color;
  final TextAlign? textAlign;
  final TextOverflow? overflow;
  final int? maxLines;
  final double? lineHeight;
  final TextDecoration? decoration;
  final FontStyle? fontStyle;
  final String? fontFamily;
  final double? letterSpacing;
  final TextStyle? style;

  const CustomText(
    this.text, {
    super.key,
    this.style,
    this.fontSize,
    this.fontWeight,
    this.color,
    this.textAlign,
    this.overflow,
    this.maxLines,
    this.lineHeight,
    this.decoration,
    this.fontStyle,
    this.fontFamily,
    this.letterSpacing,
  });

  @override
  Widget build(BuildContext context) {
    TextStyle baseStyle;
    if (fontFamily != null) {
      try {
        baseStyle = GoogleFonts.getFont(fontFamily!);
      } catch (e) {
        baseStyle = GoogleFonts.inter();
      }
    } else {
      baseStyle = GoogleFonts.inter();
    }

    final computedStyle = baseStyle.copyWith(
      fontSize: fontSize,
      fontWeight: fontWeight,
      color: color,
      height: lineHeight,
      decoration: decoration,
      fontStyle: fontStyle,
      letterSpacing: letterSpacing,
    );

    final finalStyle = style != null
        ? style!.merge(computedStyle)
        : computedStyle.copyWith(
            fontSize: fontSize ?? 14,
            fontWeight: fontWeight ?? FontWeight.normal,
            color: color ?? Colors.black,
            decoration: decoration,
          );

    return Text(
      text,
      textAlign: textAlign,
      overflow: overflow,
      maxLines: maxLines,

      style: finalStyle,
    );
  }
}
