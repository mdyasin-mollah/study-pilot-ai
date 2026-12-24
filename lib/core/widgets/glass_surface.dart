import 'dart:ui';
import 'package:flutter/material.dart';
import '../../app/theme.dart';

class GlassSurface extends StatelessWidget {
  const GlassSurface({super.key, required this.child, this.padding = const EdgeInsets.all(16), this.radius = 22});
  final Widget child;
  final EdgeInsetsGeometry padding;
  final double radius;

  @override
  Widget build(BuildContext context) {
    final mood = Theme.of(context).extension<MoodColors>();
    if (mood?.isGlass != true) {
      return Container(
        padding: padding,
        decoration: BoxDecoration(
          color: Theme.of(context).cardTheme.color,
          borderRadius: BorderRadius.circular(radius),
          border: Border.all(color: Theme.of(context).dividerColor),
        ),
        child: child,
      );
    }
    return ClipRRect(
      borderRadius: BorderRadius.circular(radius),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 22, sigmaY: 22),
        child: Container(
          padding: padding,
          decoration: BoxDecoration(
            color: const Color(0x40FFFFFF),
            borderRadius: BorderRadius.circular(radius),
            border: Border.all(color: const Color(0xB3FFFFFF), width: 1.15),
            boxShadow: const [
              BoxShadow(color: Color(0x33000000), blurRadius: 26, offset: Offset(0, 12)),
              BoxShadow(color: Color(0x33FFFFFF), blurRadius: 12, offset: Offset(-2, -2)),
            ],
          ),
          child: child,
        ),
      ),
    );
  }
}
