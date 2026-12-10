import 'package:flutter/material.dart';
import 'package:uae_dirham_symbol/src/util.dart';

const String _kDirhamFont = 'Dirham';
const String _kDirhamPackage = 'uae_dirham_symbol';

/// Builds an inline "symbol + amount" span. The symbol uses the Dirham font,
/// the amount uses [style] as-is, so both inherit size/color/weight.
TextSpan _dirhamSpan(
  double amount, {
  TextStyle? style,
  bool includeDecimal = true,
  bool isFormatted = true,
  int spacing = 0,
}) {
  return TextSpan(
    style: style,
    children: [
      TextSpan(
        text: Util.parseHtmlEntity('&#xea;'),
        style: const TextStyle(
          fontFamily: _kDirhamFont,
          package: _kDirhamPackage,
        ),
      ),
      TextSpan(
        text: '${' ' * spacing}'
            '${Util.formattedAmount(amount, includeDecimal: includeDecimal, isFormatted: isFormatted)}',
      ),
    ],
  );
}

/// Number extensions that render a value with the Dirham symbol.
extension DirhamNumExtension on num {
  /// `99.99.toDirham()` -> symbol + "99.99". Pass `includeDecimal: false`
  /// to drop the decimals.
  Widget toDirham({
    TextStyle? style,
    bool includeDecimal = true,
    bool isFormatted = true,
    int spacing = 0,
  }) =>
      Text.rich(
        _dirhamSpan(
          toDouble(),
          style: style,
          includeDecimal: includeDecimal,
          isFormatted: isFormatted,
          spacing: spacing,
        ),
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        textDirection: TextDirection.ltr,
      );

  /// `200.toDirhamDeal(150)` -> struck-through 200 next to 150 with a "-25%" tag.
  Widget toDirhamDeal(
    num dealAmount, {
    DirhamTagType tagType = DirhamTagType.percent,
  }) =>
      DirhamDealPrice(
        originalAmount: toDouble(),
        dealAmount: dealAmount.toDouble(),
        tagType: tagType,
      );
}

/// What the tag next to a [DirhamDealPrice] shows.
enum DirhamTagType {
  /// "-25%"
  percent,

  /// "Save" followed by the symbol and amount
  amountOff,

  /// No tag.
  none,
}

/// Original price (struck through), deal price and an optional discount tag.
class DirhamDealPrice extends StatelessWidget {
  final double originalAmount;
  final double dealAmount;
  final DirhamTagType tagType;
  final Axis axis;
  final TextStyle? dealStyle;
  final TextStyle? originalStyle;
  final Color tagBackgroundColor;
  final Color tagTextColor;
  final bool includeDecimal;
  final double gap;

  const DirhamDealPrice({
    super.key,
    required this.originalAmount,
    required this.dealAmount,
    this.tagType = DirhamTagType.percent,
    this.axis = Axis.horizontal,
    this.dealStyle,
    this.originalStyle,
    this.tagBackgroundColor = const Color(0xFFD32F2F),
    this.tagTextColor = Colors.white,
    this.includeDecimal = true,
    this.gap = 8,
  });

  /// Discount as a whole percentage, e.g. 200 -> 150 gives 25.
  int get discountPercent => originalAmount <= 0
      ? 0
      : (((originalAmount - dealAmount) / originalAmount) * 100).round();

  @override
  Widget build(BuildContext context) {
    final deal = dealStyle ??
        const TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Color(0xFFD32F2F));
    final original = originalStyle ??
        const TextStyle(
          fontSize: 14,
          color: Colors.grey,
          decoration: TextDecoration.lineThrough,
        );

    final hasTag = tagType != DirhamTagType.none && dealAmount < originalAmount;
    final children = <Widget>[
      dealAmount.toDirham(style: deal, includeDecimal: includeDecimal),
      originalAmount.toDirham(style: original, includeDecimal: includeDecimal),
      if (hasTag) _buildTag(),
    ];

    final spaced = <Widget>[
      for (var i = 0; i < children.length; i++) ...[
        if (i > 0)
          axis == Axis.horizontal
              ? SizedBox(width: gap)
              : SizedBox(height: gap / 2),
        children[i],
      ],
    ];

    return axis == Axis.horizontal
        ? Row(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: spaced,
          )
        : Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: spaced,
          );
  }

  Widget _buildTag() {
    final style = TextStyle(
        color: tagTextColor, fontSize: 12, fontWeight: FontWeight.bold);
    final Widget content = tagType == DirhamTagType.percent
        ? Text('-$discountPercent%', style: style)
        : DirhamTag(
            amount: originalAmount - dealAmount,
            prefix: 'Save',
            backgroundColor: tagBackgroundColor,
            textColor: tagTextColor,
            includeDecimal: includeDecimal,
          );
    if (content is DirhamTag) return content;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      decoration: BoxDecoration(
        color: tagBackgroundColor,
        borderRadius: BorderRadius.circular(4),
      ),
      child: content,
    );
  }
}

/// Pill badge with an amount, e.g. "Save AED 9.99", "9.99 Off",
/// "Free delivery over AED 100".
class DirhamTag extends StatelessWidget {
  final double amount;

  /// Text before the amount, e.g. "Save". Omit for none.
  final String? prefix;

  /// Text after the amount, e.g. "Off". Omit for none.
  final String? suffix;
  final Color backgroundColor;
  final Color textColor;
  final double fontSize;
  final bool includeDecimal;
  final bool isFormatted;
  final BorderRadiusGeometry borderRadius;
  final EdgeInsetsGeometry padding;

  const DirhamTag({
    super.key,
    required this.amount,
    this.prefix,
    this.suffix,
    this.backgroundColor = const Color(0xFFD32F2F),
    this.textColor = Colors.white,
    this.fontSize = 12,
    this.includeDecimal = true,
    this.isFormatted = true,
    this.borderRadius = const BorderRadius.all(Radius.circular(20)),
    this.padding = const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
  });

  @override
  Widget build(BuildContext context) {
    final style = TextStyle(
      color: textColor,
      fontSize: fontSize,
      fontWeight: FontWeight.bold,
    );
    return Container(
      padding: padding,
      decoration:
          BoxDecoration(color: backgroundColor, borderRadius: borderRadius),
      child: Text.rich(
        TextSpan(
          style: style,
          children: [
            if (prefix != null) TextSpan(text: '$prefix '),
            _dirhamSpan(amount,
                includeDecimal: includeDecimal, isFormatted: isFormatted),
            if (suffix != null) TextSpan(text: ' $suffix'),
          ],
        ),
        maxLines: 1,
        textDirection: TextDirection.ltr,
      ),
    );
  }
}
