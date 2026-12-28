import 'package:core_ui_kit/core_ui_kit.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import '../widgets/guest_welcome_hero.dart';
import '../widgets/guest_welcome_header.dart';
import '../widgets/guest_guide_video_background.dart';

class GuestWelcomePage extends StatefulWidget {
  const GuestWelcomePage({super.key});

  @override
  State<GuestWelcomePage> createState() => _GuestWelcomePageState();
}

class _GuestWelcomePageState extends State<GuestWelcomePage> {
  final _scroll = ScrollController();
  PointerDownEvent? _start;
  double _remainingScroll = 0;

  @override
  void dispose() {
    _scroll.dispose();
    super.dispose();
  }

  void _openGuestHome() {
    if (ModalRoute.isCurrentOf(context) == true) {
      context.push('/guest-guide/discover');
    }
  }

  void _finishSwipe(PointerUpEvent event) {
    final start = _start;
    _start = null;
    if (start == null || start.pointer != event.pointer) return;
    final delta = start.position - event.position;
    if (delta.dy >= _remainingScroll + 100 && delta.dy > delta.dx.abs()) {
      _openGuestHome();
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle(
        statusBarColor: colors.surface.withValues(alpha: 0),
        statusBarIconBrightness: Brightness.light,
        statusBarBrightness: Brightness.dark,
        systemStatusBarContrastEnforced: false,
      ),
      child: Scaffold(
        body: Stack(
          fit: StackFit.expand,
          children: [
            const GuestGuideVideoBackground(
              posterAsset: 'assets/images/guest_welcome_poster.jpg',
            ),
            DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  stops: const [0, .22, .56, 1],
                  colors: [
                    AppColorTokens.brandNavy.withValues(alpha: .28),
                    AppColorTokens.brandNavy.withValues(alpha: .042),
                    AppColorTokens.brandNavy.withValues(alpha: .70),
                    AppColorTokens.brandNavy.withValues(alpha: .70),
                  ],
                ),
              ),
            ),
            SafeArea(
              minimum: const EdgeInsets.fromLTRB(24, 16, 24, 40),
              child: Listener(
                onPointerDown: (event) {
                  _start = event;
                  _remainingScroll = _scroll.position.extentAfter;
                },
                onPointerCancel: (_) => _start = null,
                onPointerUp: _finishSwipe,
                child: CustomScrollView(
                  controller: _scroll,
                  physics: const BouncingScrollPhysics(
                    parent: AlwaysScrollableScrollPhysics(),
                  ),
                  slivers: [
                    SliverFillRemaining(
                      hasScrollBody: false,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          const GuestWelcomeHeader(),
                          const SizedBox(height: 32),
                          const Spacer(),
                          GuestWelcomeHero(onBrowse: _openGuestHome),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
