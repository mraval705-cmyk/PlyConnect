import 'package:flutter/material.dart';
import '../../resources/color_resources.dart';

/// Shows a static number formatted with an optional prefix.
class AnimatedNumber extends StatelessWidget {
  final num value;
  final TextStyle? style;
  final Duration duration;
  final String prefix;

  const AnimatedNumber({
    super.key,
    required this.value,
    this.style,
    this.duration = const Duration(milliseconds: 900),
    this.prefix = '',
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      '$prefix${value.toStringAsFixed(0)}',
      style:
          style ??
          const TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: ColorResources.primary,
          ),
    );
  }
}

/// A static bar that fills up to the given percentage.
class AnimatedBar extends StatelessWidget {
  final double percent;
  final Color color;

  const AnimatedBar({
    super.key,
    required this.percent,
    this.color = ColorResources.primary,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 8,
      decoration: BoxDecoration(
        color: ColorResources.background,
        borderRadius: BorderRadius.circular(6),
      ),
      child: FractionallySizedBox(
        alignment: Alignment.centerLeft,
        widthFactor: percent.clamp(0.0, 1.0),
        child: Container(
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(6),
          ),
        ),
      ),
    );
  }
}
