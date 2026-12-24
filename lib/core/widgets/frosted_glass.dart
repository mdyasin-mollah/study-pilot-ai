import 'dart:ui';

import 'package:flutter/material.dart';

import '../../app/theme.dart';

/// A reusable frosted-glass surface that adapts its tint to the active mood.
///
/// Blur is intentionally applied in every mood (Light, Dark, Comfort and
/// Glass), while tint and border colors preserve readable contrast.
class FrostedGlass extends StatelessWidget {
  const FrostedGlass({
    required this.child,
    super.key,
    this.padding = const EdgeInsets.all(16),
    this.borderRadius = 22,
    this.blurSigma = 12,
    this.tintColor,
    this.borderColor,
    this.borderWidth = 1,
    this.clipBehavior = Clip.antiAlias,
  }) : assert(blurSigma >= 0), assert(borderWidth >= 0);

  final Widget child;
  final EdgeInsetsGeometry padding;
  final double borderRadius;
  final double blurSigma;
  final Color? tintColor;
  final Color? borderColor;
  final double borderWidth;
  final Clip clipBehavior;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final mood = theme.extension<MoodColors>();
    final isGlass = mood?.isGlass ?? false;
    final isDark = theme.brightness == Brightness.dark;
    final isComfort = mood != null &&
        !isDark &&
        mood.background == const Color(0xFFF3EBDD);

    final fill = tintColor ??
        (isGlass
            ? Colors.white.withValues(alpha: .20)
            : isDark
                ? const Color(0xFF202A3A).withValues(alpha: .72)
                : isComfort
                    ? const Color(0xFFFFF7E9).withValues(alpha: .72)
                    : Colors.white.withValues(alpha: .72));
    final stroke = borderColor ??
        (isGlass
            ? Colors.white.withValues(alpha: .58)
            : isDark
                ? Colors.white.withValues(alpha: .13)
                : isComfort
                    ? const Color(0xFFB99A70).withValues(alpha: .32)
                    : Colors.white.withValues(alpha: .88));

    return ClipRRect(
      borderRadius: BorderRadius.circular(borderRadius),
      clipBehavior: clipBehavior,
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: blurSigma, sigmaY: blurSigma),
        child: DecoratedBox(
          decoration: BoxDecoration(
            color: fill,
            borderRadius: BorderRadius.circular(borderRadius),
            border: Border.all(color: stroke, width: borderWidth),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: isDark ? .18 : .07),
                blurRadius: 22,
                offset: const Offset(0, 9),
              ),
              if (isGlass)
                BoxShadow(
                  color: Colors.white.withValues(alpha: .12),
                  blurRadius: 12,
                  offset: const Offset(-2, -2),
                ),
            ],
          ),
          child: Padding(padding: padding, child: child),
        ),
      ),
    );
  }
}
