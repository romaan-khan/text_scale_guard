/// Adaptive layout helpers for large system text scaling.
library;

import 'package:flutter/material.dart';

enum TextScaleRisk { normal, large, extreme }

TextScaleRisk riskForScale(double scale) => scale >= 1.8
    ? TextScaleRisk.extreme
    : scale >= 1.3
        ? TextScaleRisk.large
        : TextScaleRisk.normal;

/// Spacing that grows gently with text scale instead of breaking layouts.
double adaptiveSpacing(double base, double scale) =>
    base * (1 + (scale - 1).clamp(0, 1) * 0.5);

/// True when a row should become a column at this text scale / width.
bool shouldStack(
        {required double scale,
        required double width,
        double breakpoint = 600}) =>
    scale >= 1.6 || width < breakpoint;

/// Clamps runaway scaling while still respecting the user's preference
/// up to [maxScale] (never below 1.3 by default, for accessibility).
class TextScaleGuard extends StatelessWidget {
  const TextScaleGuard({super.key, required this.child, this.maxScale = 2.0});
  final Widget child;
  final double maxScale;
  @override
  Widget build(BuildContext context) {
    final mq = MediaQuery.of(context);
    final current = mq.textScaler.scale(1);
    if (current <= maxScale) return child;
    return MediaQuery(
      data: mq.copyWith(textScaler: TextScaler.linear(maxScale)),
      child: child,
    );
  }
}

/// Row that stacks vertically at large text scales.
class AdaptiveRow extends StatelessWidget {
  const AdaptiveRow({super.key, required this.children, this.spacing = 12});
  final List<Widget> children;
  final double spacing;
  @override
  Widget build(BuildContext context) {
    final scale = MediaQuery.textScalerOf(context).scale(1);
    return LayoutBuilder(builder: (context, c) {
      if (shouldStack(scale: scale, width: c.maxWidth)) {
        return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              for (final w in children)
                Padding(padding: EdgeInsets.only(bottom: spacing), child: w)
            ]);
      }
      return Row(children: [
        for (final w in children)
          Expanded(
              child:
                  Padding(padding: EdgeInsets.only(right: spacing), child: w))
      ]);
    });
  }
}
