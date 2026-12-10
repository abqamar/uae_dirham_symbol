import 'package:flutter/material.dart';
import 'package:uae_dirham_symbol/src/util.dart';

class UaeDirhamSymbol extends StatelessWidget {
  final double? fontSize;
  final FontWeight? fontWeight;
  final Color? color;
  final TextAlign? textAlign;

  const UaeDirhamSymbol({
    super.key,
    this.fontSize,
    this.fontWeight,
    this.color,
    this.textAlign,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      Util.parseHtmlEntity("&#xea;"),
      style: TextStyle(
        fontFamily: 'Dirham', // Supported font that display dirham font
        package: 'uae_dirham_symbol',
        fontSize: fontSize,
        fontWeight: fontWeight ?? FontWeight.normal,
        color: color,
      ),
      overflow: TextOverflow.ellipsis,
      maxLines: 1,
      textDirection: TextDirection.ltr,
      textAlign: textAlign ?? TextAlign.start,
    );
  }
}
