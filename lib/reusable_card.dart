import 'package:flutter/material.dart';

class ReusableCard extends StatelessWidget {
  // Use final for properties in a StatelessWidget
  final Color color;
  final Widget? child;
  final VoidCallback? onPressed;

  // Constructor with named parameters and the 'key' argument to satisfy linter
  const ReusableCard({
    super.key,
    required this.color,
    this.child,
    this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPressed,
      child: Container(
        child: child,
        margin: const EdgeInsets.all(15.0),
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(10.0),
        ),
      ),
    );
  }
}