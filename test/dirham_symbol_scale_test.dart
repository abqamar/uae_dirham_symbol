import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:uae_dirham_symbol/uae_dirham_symbol.dart';

/// Font size of the symbol span (the one whose text is the Dirham glyph).
double? _symbolSize(WidgetTester t) {
  double? found;
  void walk(InlineSpan span) {
    if (span is! TextSpan) return;
    if (span.text == '\u00ea') found = span.style?.fontSize;
    span.children?.forEach(walk);
  }

  walk(t.widget<Text>(find.byType(Text).first).textSpan!);
  return found;
}

Widget _app(Widget c) => MaterialApp(home: Scaffold(body: c));

void main() {
  testWidgets('UaeDirhamSymbolTextView scales symbol by default (0.9)',
      (t) async {
    await t.pumpWidget(
        _app(const UaeDirhamSymbolTextView(amount: 10, fontSize: 20)));
    expect(_symbolSize(t), closeTo(18, 1e-9));
    expect(find.text('ê10.00', findRichText: true), findsOneWidget);
  });

  testWidgets('symbolScale 1.0 keeps full size, custom scale applies',
      (t) async {
    await t.pumpWidget(_app(const UaeDirhamSymbolTextView(
        amount: 10, fontSize: 20, symbolScale: 1.0)));
    expect(_symbolSize(t), 20);
    await t.pumpWidget(_app(const UaeDirhamSymbolTextView(
        amount: 10, fontSize: 20, symbolScale: 0.5)));
    expect(_symbolSize(t), 10);
  });

  testWidgets('no fontSize falls back to the default text size (14)',
      (t) async {
    await t.pumpWidget(_app(const UaeDirhamSymbolTextView(amount: 10)));
    expect(_symbolSize(t), closeTo(14 * 0.9, 1e-9));
  });

  testWidgets('toDirham, tag and counter scale the symbol', (t) async {
    await t.pumpWidget(_app(10.toDirham(style: const TextStyle(fontSize: 30))));
    expect(_symbolSize(t), closeTo(27, 1e-9));
    await t.pumpWidget(_app(
        10.toDirham(style: const TextStyle(fontSize: 30), symbolScale: 1)));
    expect(_symbolSize(t), 30);
    await t.pumpWidget(_app(const DirhamTag(amount: 5, fontSize: 20)));
    expect(_symbolSize(t), closeTo(18, 1e-9));
    await t.pumpWidget(_app(10.toDirhamCounter(
        style: const TextStyle(fontSize: 40), duration: Duration.zero)));
    expect(_symbolSize(t), closeTo(36, 1e-9));
  });
}
