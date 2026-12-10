import 'package:flutter/material.dart';
import 'package:uae_dirham_symbol/src/dirham_span.dart';

class UaeDirhamSymbolTextView extends StatelessWidget {
  final double amount;
  final double? fontSize;
  final FontWeight? fontWeight;
  final Color? color;
  final TextAlign? textAlign;
  final bool includeDecimal;
  final bool isFormatted;
  final TextDecoration? decoration;
  final TextDecorationStyle? decorationStyle;
  final int spacing;

  /// Symbol size relative to [fontSize] (default 0.9). The Dirham glyph is
  /// taller than digits at equal size; use 1.0 to render it at full size.
  final double symbolScale;

  const UaeDirhamSymbolTextView(
      {super.key,
      required this.amount,
      this.fontSize,
      this.fontWeight,
      this.color,
      this.textAlign,
      this.includeDecimal = true,
      this.isFormatted = true,
      this.decoration,
      this.decorationStyle,
      this.spacing = 0,
      this.symbolScale = kDirhamSymbolScale});

  @override
  Widget build(BuildContext context) {
    final style = TextStyle(
        fontFamily: 'Dirham',
        package: 'uae_dirham_symbol',
        fontSize: fontSize,
        fontWeight: fontWeight ?? FontWeight.normal,
        color: color,
        decoration: decoration,
        decorationStyle: decorationStyle);
    return Text.rich(
      dirhamSpan(
        amount,
        style: style,
        includeDecimal: includeDecimal,
        isFormatted: isFormatted,
        spacing: spacing,
        symbolSize: dirhamSymbolSize(context, style, symbolScale),
      ),
      overflow: TextOverflow.ellipsis,
      maxLines: 1,
      textDirection: TextDirection.ltr,
      textAlign: textAlign ?? TextAlign.start,
    );
  }
}
