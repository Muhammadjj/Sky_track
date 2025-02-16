import 'package:flutter/material.dart';

class FadeSlideAnimation extends StatelessWidget {
  const FadeSlideAnimation({
    required this.controller,
    required this.child,
    super.key,
  });
  final AnimationController controller;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return RepaintBoundary(
      child: AnimatedBuilder(
        animation: controller,
        builder: (context, child) {
          var animValue = controller.value * 2;
          animValue = (animValue.clamp(0.0, 1.0) * 2 - 1).abs();

          return FadeTransition(
            opacity: Tween<double>(begin: 0, end: 1).animate(
              CurvedAnimation(
                parent: controller,
                curve: const Interval(0, 1, curve: Curves.easeInOut),
              ),
            ),
            child: SlideTransition(
              position: Tween<Offset>(
                begin: const Offset(0, 0.5),
                end: Offset.zero,
              ).animate(
                CurvedAnimation(
                  parent: controller,
                  curve: const Interval(0, 1, curve: Curves.easeInOut),
                ),
              ),
              child: child,
            ),
          );
        },
        child: child,
      ),
    );
  }
}
