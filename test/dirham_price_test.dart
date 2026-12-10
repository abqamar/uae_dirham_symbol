import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:uae_dirham_symbol/uae_dirham_symbol.dart';

String _text(WidgetTester t) => t
    .widgetList<Text>(find.byType(Text))
    .map((w) => w.textSpan?.toPlainText() ?? w.data ?? '')
    .join('|');

void main() {
  testWidgets('toDirham formats with symbol and commas', (t) async {
    await t.pumpWidget(MaterialApp(home: 1500.toDirham()));
    expect(_text(t), 'ê1,500.00');
    await t
        .pumpWidget(MaterialApp(home: 99.99.toDirham(includeDecimal: false)));
    expect(_text(t), 'ê99');
  });

  testWidgets('toDirhamDeal shows -25% tag', (t) async {
    await t.pumpWidget(MaterialApp(home: 200.toDirhamDeal(150)));
    expect(_text(t), contains('-25%'));
    expect(_text(t), contains('150.00'));
    expect(_text(t), contains('200.00'));
  });

  testWidgets('amountOff tag and vertical axis', (t) async {
    await t.pumpWidget(const MaterialApp(
      home: DirhamDealPrice(
        originalAmount: 500,
        dealAmount: 350,
        tagType: DirhamTagType.amountOff,
        axis: Axis.vertical,
      ),
    ));
    expect(_text(t), contains('Save'));
    expect(_text(t), contains('150.00'));
    expect(find.byType(Column), findsWidgets);
  });

  testWidgets('DirhamTag prefix/suffix', (t) async {
    await t.pumpWidget(
        const MaterialApp(home: DirhamTag(amount: 9.99, suffix: 'Off')));
    expect(_text(t), 'ê9.99 Off');
  });

  testWidgets('no tag when deal is not cheaper', (t) async {
    await t.pumpWidget(MaterialApp(home: 100.toDirhamDeal(100)));
    expect(_text(t), isNot(contains('%')));
  });
}
