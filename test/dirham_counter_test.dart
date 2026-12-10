import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:uae_dirham_symbol/uae_dirham_symbol.dart';

String _text(WidgetTester t) => t
    .widgetList<Text>(find.byType(Text))
    .map((w) => w.textSpan?.toPlainText() ?? w.data ?? '')
    .join('|');

Widget _app(Widget child) => MaterialApp(home: child);

void main() {
  _timingTests();
  testWidgets('counts up from 0 to a decimal amount', (t) async {
    await t.pumpWidget(_app(const DirhamCounter(amount: 1250.5)));
    expect(_text(t), 'ê0.00');
    await t.pump(const Duration(milliseconds: 600));
    final mid = _text(t);
    expect(mid, isNot('ê0.00'));
    expect(mid, isNot('ê1,250.50'));
    await t.pumpAndSettle();
    expect(_text(t), 'ê1,250.50');
  });

  testWidgets('whole numbers without decimals', (t) async {
    await t.pumpWidget(
        _app(const DirhamCounter(amount: 1500, includeDecimal: false)));
    await t.pumpAndSettle();
    expect(_text(t), 'ê1,500');
  });

  testWidgets('animateOnFirstBuild false shows value immediately', (t) async {
    await t.pumpWidget(
        _app(const DirhamCounter(amount: 99.99, animateOnFirstBuild: false)));
    expect(_text(t), 'ê99.99');
  });

  testWidgets('animates from current value when amount changes', (t) async {
    await t.pumpWidget(
        _app(const DirhamCounter(amount: 100, animateOnFirstBuild: false)));
    await t.pumpWidget(
        _app(const DirhamCounter(amount: 200, animateOnFirstBuild: false)));
    await t.pump(const Duration(milliseconds: 300));
    final v = _text(t);
    expect(v, isNot('ê100.00'));
    expect(v, isNot('ê200.00'));
    await t.pumpAndSettle();
    expect(_text(t), 'ê200.00');
  });

  testWidgets('extension', (t) async {
    await t.pumpWidget(_app(250.toDirhamCounter()));
    await t.pumpAndSettle();
    expect(_text(t), 'ê250.00');
  });
}

void _timingTests() {
  const zero = 'ê0.00';
  const full = 'ê1,000.00';

  testWidgets('speed 2 finishes in half the duration', (t) async {
    await t.pumpWidget(_app(const DirhamCounter(
      amount: 1000,
      duration: Duration(seconds: 2),
      speed: 2,
      curve: Curves.linear,
    )));
    await t.pump(const Duration(milliseconds: 1001));
    expect(_text(t), full);
  });

  testWidgets('speed 0.5 is still running after the base duration', (t) async {
    await t.pumpWidget(_app(const DirhamCounter(
      amount: 1000,
      duration: Duration(seconds: 1),
      speed: 0.5,
      curve: Curves.linear,
    )));
    await t.pump(const Duration(milliseconds: 1001));
    expect(_text(t), isNot(full));
    await t.pumpAndSettle();
    expect(_text(t), full);
  });

  testWidgets('delay holds the start value, then animates', (t) async {
    var ended = 0;
    await t.pumpWidget(_app(DirhamCounter(
      amount: 1000,
      delay: const Duration(seconds: 1),
      duration: const Duration(seconds: 1),
      curve: Curves.linear,
      onEnd: () => ended++,
    )));
    await t.pump(const Duration(milliseconds: 900));
    expect(_text(t), zero);
    await t.pump(const Duration(milliseconds: 150)); // delay over, timer fired
    await t.pump(); // first frame starts the animation clock
    await t.pump(const Duration(milliseconds: 500));
    expect(_text(t), isNot(zero));
    expect(_text(t), isNot(full));
    await t.pumpAndSettle();
    expect(_text(t), full);
    expect(ended, 1);
  });

  testWidgets('increaseDuration / decreaseDuration are used by direction',
      (t) async {
    Widget build(double a) => _app(DirhamCounter(
          amount: a,
          animateOnFirstBuild: false,
          duration: const Duration(seconds: 10),
          increaseDuration: const Duration(seconds: 1),
          decreaseDuration: const Duration(seconds: 2),
          curve: Curves.linear,
        ));
    await t.pumpWidget(build(0));
    await t.pumpWidget(build(1000)); // up: 1 s
    await t.pump(const Duration(milliseconds: 1001));
    expect(_text(t), full);
    await t.pumpWidget(build(0)); // down: 2 s
    await t.pump(const Duration(milliseconds: 1000));
    expect(_text(t), isNot(zero));
    await t.pump(const Duration(milliseconds: 1001));
    expect(_text(t), zero);
  });

  testWidgets('controller.replay() counts from 0 again', (t) async {
    final c = DirhamCounterController();
    await t.pumpWidget(_app(DirhamCounter(amount: 1000, controller: c)));
    await t.pumpAndSettle();
    expect(_text(t), full);
    c.replay();
    await t.pump();
    await t.pump(const Duration(milliseconds: 100));
    expect(_text(t), isNot(full));
    await t.pumpAndSettle();
    expect(_text(t), full);
  });

  test('speed must be positive', () {
    expect(() => DirhamCounter(amount: 1, speed: 0), throwsAssertionError);
  });
}
