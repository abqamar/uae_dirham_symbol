import 'dart:async';

import 'package:flutter/material.dart';
import 'package:uae_dirham_symbol/src/dirham_span.dart';

/// Lets you re-run a [DirhamCounter] animation from code.
///
/// ```dart
/// final controller = DirhamCounterController();
/// DirhamCounter(amount: 1250, controller: controller);
/// controller.replay(); // counts from 0 again
/// ```
class DirhamCounterController {
  _DirhamCounterState? _state;

  /// Counts again from 0 up to the current amount.
  void replay() => _state?._replay();
}

/// Animated count-up/down amount with the Dirham symbol.
///
/// Works for whole and decimal amounts. The first build counts up from 0
/// (set [animateOnFirstBuild] to false to show [amount] immediately), and
/// every later change to [amount] animates from the value currently shown.
///
/// Timing: [duration] is the base length. [increaseDuration] and
/// [decreaseDuration] override it when the amount goes up or down, [speed]
/// scales whichever applies (2 = twice as fast, 0.5 = half speed), and
/// [delay] waits before each animation starts.
class DirhamCounter extends StatefulWidget {
  final double amount;
  final Duration duration;
  final Duration? increaseDuration;
  final Duration? decreaseDuration;
  final double speed;
  final Duration delay;
  final Curve curve;
  final TextStyle? style;
  final bool includeDecimal;
  final bool isFormatted;
  final int spacing;
  final double symbolScale;
  final bool animateOnFirstBuild;
  final VoidCallback? onEnd;
  final DirhamCounterController? controller;

  const DirhamCounter({
    super.key,
    required this.amount,
    this.duration = const Duration(milliseconds: 1200),
    this.increaseDuration,
    this.decreaseDuration,
    this.speed = 1.0,
    this.delay = Duration.zero,
    this.curve = Curves.easeOutCubic,
    this.style,
    this.includeDecimal = true,
    this.isFormatted = true,
    this.spacing = 0,
    this.symbolScale = kDirhamSymbolScale,
    this.animateOnFirstBuild = true,
    this.onEnd,
    this.controller,
  }) : assert(speed > 0, 'speed must be greater than 0');

  @override
  State<DirhamCounter> createState() => _DirhamCounterState();
}

class _DirhamCounterState extends State<DirhamCounter>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  Timer? _delayTimer;
  late double _from;
  late double _to;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this)
      ..addStatusListener((status) {
        if (status == AnimationStatus.completed) widget.onEnd?.call();
      });
    widget.controller?._state = this;
    _to = widget.amount;
    _from = widget.animateOnFirstBuild ? 0 : widget.amount;
    _start();
  }

  @override
  void didUpdateWidget(DirhamCounter old) {
    super.didUpdateWidget(old);
    if (old.controller != widget.controller) {
      if (old.controller?._state == this) old.controller!._state = null;
      widget.controller?._state = this;
    }
    if (old.amount != widget.amount) {
      _from = _value; // continue from what is on screen
      _to = widget.amount;
      _start();
    }
  }

  double get _value =>
      _from + (_to - _from) * widget.curve.transform(_controller.value);

  Duration get _effectiveDuration {
    final base = _to >= _from
        ? (widget.increaseDuration ?? widget.duration)
        : (widget.decreaseDuration ?? widget.duration);
    return Duration(microseconds: (base.inMicroseconds / widget.speed).round());
  }

  void _replay() {
    _from = 0;
    _to = widget.amount;
    _start();
  }

  void _start() {
    _delayTimer?.cancel();
    _controller.stop();
    _controller.value = 0;
    if (_from == _to) return;
    _controller.duration = _effectiveDuration;
    if (widget.delay == Duration.zero) {
      _controller.forward();
    } else {
      _delayTimer = Timer(widget.delay, () {
        if (mounted) _controller.forward();
      });
    }
  }

  @override
  void dispose() {
    if (widget.controller?._state == this) widget.controller!._state = null;
    _delayTimer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Tabular figures keep digits the same width so the text doesn't jitter.
    final base = DefaultTextStyle.of(context).style.merge(widget.style);
    final merged = base.copyWith(
      fontFeatures: [...?base.fontFeatures, const FontFeature.tabularFigures()],
    );
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, _) => Text.rich(
        dirhamSpan(
          _value,
          style: merged,
          includeDecimal: widget.includeDecimal,
          isFormatted: widget.isFormatted,
          spacing: widget.spacing,
          symbolSize: dirhamSymbolSize(context, merged, widget.symbolScale),
        ),
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        textDirection: TextDirection.ltr,
      ),
    );
  }
}

extension DirhamCounterExtension on num {
  /// `1250.toDirhamCounter()` counts up to 1,250.00 with the Dirham symbol.
  Widget toDirhamCounter({
    TextStyle? style,
    Duration duration = const Duration(milliseconds: 1200),
    double speed = 1.0,
    Duration delay = Duration.zero,
    Curve curve = Curves.easeOutCubic,
    bool includeDecimal = true,
    bool isFormatted = true,
    int spacing = 0,
    double symbolScale = kDirhamSymbolScale,
  }) =>
      DirhamCounter(
        amount: toDouble(),
        style: style,
        duration: duration,
        speed: speed,
        delay: delay,
        curve: curve,
        includeDecimal: includeDecimal,
        isFormatted: isFormatted,
        spacing: spacing,
        symbolScale: symbolScale,
      );
}
