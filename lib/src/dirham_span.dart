import 'package:flutter/widgets.dart';
import 'package:uae_dirham_symbol/src/util.dart';

const String kDirhamFont = 'Dirham';
const String kDirhamPackage = 'uae_dirham_symbol';

/// Default [symbolScale]. The Dirham glyph is ~0.85 em tall and hangs below the
/// baseline, while digits are ~0.71 em tall, so at equal font size the symbol
/// looks oversized. 0.9 lines the symbol up with the digits.
const double kDirhamSymbolScale = 0.9;

/// Font size to use for the symbol: the effective text size of [style] (or the
/// surrounding [DefaultTextStyle]) multiplied by [scale].
double dirhamSymbolSize(BuildContext context, TextStyle? style, double scale) {
  final size = DefaultTextStyle.of(context).style.merge(style).fontSize ?? 14.0;
  return size * scale;
}

/// Builds an inline "symbol + amount" span. The symbol uses the Dirham font,
/// the amount uses [style] as-is, so both inherit size/color/weight.
/// [symbolSize] overrides the symbol's font size (see [dirhamSymbolSize]).
TextSpan dirhamSpan(
  double amount, {
  TextStyle? style,
  bool includeDecimal = true,
  bool isFormatted = true,
  int spacing = 0,
  double? symbolSize,
}) {
  return TextSpan(
    style: style,
    children: [
      TextSpan(
        text: Util.parseHtmlEntity('&#xea;'),
        style: TextStyle(
          fontFamily: kDirhamFont,
          package: kDirhamPackage,
          fontSize: symbolSize,
        ),
      ),
      TextSpan(
        text: '${' ' * spacing}'
            '${Util.formattedAmount(amount, includeDecimal: includeDecimal, isFormatted: isFormatted)}',
      ),
    ],
  );
}
