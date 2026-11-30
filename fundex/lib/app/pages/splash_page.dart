import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../widgets/splash_animation.dart';

CustomTransitionPage<void> buildSplashCurtainPage({
  required LocalKey key,
  required bool reduceMotion,
  required Widget child,
}) {
  return CustomTransitionPage<void>(
    key: key,
    transitionDuration: Duration.zero,
    reverseTransitionDuration: reduceMotion
        ? Duration.zero
        : const Duration(milliseconds: 900),
    child: child,
    transitionsBuilder: (context, animation, secondaryAnimation, child) {
      return SlideTransition(
        position: Tween<Offset>(
          begin: const Offset(0, -1),
          end: Offset.zero,
        ).chain(CurveTween(curve: Curves.easeOutCubic)).animate(animation),
        child: child,
      );
    },
  );
}

class SplashPage extends StatefulWidget {
  const SplashPage({super.key, required this.destination});
  final String? destination;

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage>
    with SingleTickerProviderStateMixin {
  late final AnimationController _timeline = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 3600),
    animationBehavior: AnimationBehavior.preserve,
  );

  @override
  void initState() {
    super.initState();
    _timeline.forward().whenComplete(_finishIfReady);
  }

  @override
  void didUpdateWidget(SplashPage oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (_timeline.isCompleted && oldWidget.destination != widget.destination) {
      WidgetsBinding.instance.addPostFrameCallback((_) => _finishIfReady());
    }
  }

  void _finishIfReady() {
    if (!mounted || ModalRoute.of(context)?.isActive != true) return;
    final destination = widget.destination;
    if (destination != null) context.go(destination);
  }

  @override
  void dispose() {
    _timeline.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final reducedMotion = MediaQuery.disableAnimationsOf(context);
    return AnimatedBuilder(
      animation: _timeline,
      builder: (_, _) => SplashAnimation(
        key: const Key('splash_page'),
        elapsedMs: reducedMotion ? 3600 : _timeline.value * 3600,
      ),
    );
  }
}
