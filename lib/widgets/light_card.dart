import 'package:flutter/material.dart';

class LightCard extends StatelessWidget {
  final Widget child;
  final EdgeInsets padding;
  final double elevation;
  final double radius;

  const LightCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(20),
    this.elevation = 3,
    this.radius = 12,
  });

  @override
  Widget build(BuildContext context) {
    return Theme(
      data: Theme.of(context).copyWith(
        cardColor: Colors.white,
        scaffoldBackgroundColor: Colors.white,
        colorScheme: Theme.of(
          context,
        ).colorScheme.copyWith(surface: Colors.white, onSurface: Colors.black),
        textTheme: Theme.of(
          context,
        ).textTheme.apply(bodyColor: Colors.black, displayColor: Colors.black),
      ),
      child: Card(
        elevation: elevation,
        color: Colors.white,
        shadowColor: Colors.black26,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(radius),
        ),
        child: Padding(padding: padding, child: child),
      ),
    );
  }
}
