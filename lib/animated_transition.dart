import 'package:flutter/material.dart';

class AnimatedTransition extends StatelessWidget {
  final Animation<Offset> animation;
  final Widget child;

  const AnimatedTransition({
    super.key,
    required this.animation,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: animation,
      child: child,
      builder: (context, child) {
        return Transform.translate(offset: animation.value, child: child);
      },
    );
  }
}
