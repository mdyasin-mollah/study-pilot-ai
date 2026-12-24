import 'package:flutter/material.dart';

import 'frosted_glass.dart';

/// Backwards-compatible name retained for existing screens.
/// New code should use [FrostedGlass] directly.
class GlassSurface extends StatelessWidget {
  const GlassSurface({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(16),
    this.radius = 22,
  });

  final Widget child;
  final EdgeInsetsGeometry padding;
  final double radius;

  @override
  Widget build(BuildContext context) => FrostedGlass(
        padding: padding,
        borderRadius: radius,
        blurSigma: 12,
        child: child,
      );
}
