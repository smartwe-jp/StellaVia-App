import 'dart:async';

import 'package:core_ui_kit/core_ui_kit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/localization/app_localizations_ext.dart';
import '../providers/home_banners_provider.dart';
import 'home_fund_campaign_banner.dart';

class HomeServiceBanners extends ConsumerStatefulWidget {
  const HomeServiceBanners({super.key, this.beforeVerification = false});
  final bool beforeVerification;

  @override
  ConsumerState<HomeServiceBanners> createState() => _HomeServiceBannersState();
}

class _HomeServiceBannersState extends ConsumerState<HomeServiceBanners>
    with WidgetsBindingObserver {
  // The two outer slots mirror the opposite end for seamless swiping.
  final _pages = PageController(initialPage: 1, keepPage: false);
  Timer? _timer;
  bool _visible = false;
  bool _foreground = true;
  bool _touching = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    final lifecycle = WidgetsBinding.instance.lifecycleState;
    _foreground = lifecycle == null || lifecycle == AppLifecycleState.resumed;
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _visible =
        TickerMode.valuesOf(context).enabled &&
        (ModalRoute.isCurrentOf(context) ?? true);
    _schedule();
  }

  @override
  void reassemble() {
    super.reassemble();
    ref.invalidate(homeBannersProvider);
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    _foreground = state == AppLifecycleState.resumed;
    _schedule();
  }

  void _schedule() {
    _timer?.cancel();
    if (!_visible || !_foreground || _touching) return;
    _timer = Timer(const Duration(seconds: 10), () {
      if (!_pages.hasClients || _pages.position.isScrollingNotifier.value) {
        return;
      }
      _pages.nextPage(
        duration: const Duration(milliseconds: 350),
        curve: Curves.easeInOut,
      );
    });
  }

  bool _onScroll(ScrollNotification notification) {
    if (notification.depth != 0) return false;
    if (notification is ScrollStartNotification) _timer?.cancel();
    if (notification is ScrollEndNotification) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted ||
            !_pages.hasClients ||
            _pages.position.isScrollingNotifier.value) {
          return;
        }
        final slot = _pages.page!.round();
        final count = ref.read(homeCarouselProvider).asData?.value.length ?? 0;
        if (count < 2) return;
        if (slot == 0 || slot == count + 1) {
          _pages.jumpToPage(slot == 0 ? count : 1);
        }
        final selected = (slot - 1) % count;
        if (selected != _selected) setState(() => _selected = selected);
        _schedule();
      });
    }
    return false;
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _timer?.cancel();
    _pages.dispose();
    super.dispose();
  }

  int _selected = 0;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final config = ref.watch(homeCarouselProvider);
    final banners = config.asData?.value ?? const <HomeBanner>[];
    if (config.hasError) {
      return TextButton(
        onPressed: () => ref.invalidate(homeBannersProvider),
        child: Text(context.l10n.commonRetry),
      );
    }
    if (config.hasValue && banners.isEmpty) return const SizedBox.shrink();
    return Column(
      children: [
        AspectRatio(
          aspectRatio: widget.beforeVerification ? 390 / 184 : 1074 / 610,
          child: Listener(
            onPointerDown: (_) {
              _touching = true;
              _timer?.cancel();
            },
            onPointerUp: (_) {
              _touching = false;
              _schedule();
            },
            onPointerCancel: (_) {
              _touching = false;
              _schedule();
            },
            child: banners.isEmpty
                ? const SizedBox.shrink()
                : NotificationListener<ScrollNotification>(
                    onNotification: _onScroll,
                    child: banners.length == 1
                        ? _BannerImage(banner: banners.first)
                        : PageView.builder(
                            controller: _pages,
                            itemCount: banners.length + 2,
                            itemBuilder: (context, slot) => _BannerImage(
                              banner: banners[(slot - 1) % banners.length],
                            ),
                          ),
                  ),
          ),
        ),
        SizedBox(height: widget.beforeVerification ? 10 : 8),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          spacing: widget.beforeVerification ? 4 : 6,
          children: [
            for (var i = 0; i < banners.length; i++)
              Container(
                width: widget.beforeVerification
                    ? (i == _selected ? 16 : 4)
                    : (i == _selected ? 18 : 6),
                height: widget.beforeVerification ? 4 : 6,
                decoration: BoxDecoration(
                  color: i == _selected
                      ? colors.primary
                      : colors.textSecondary.withValues(alpha: .35),
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
          ],
        ),
        if (widget.beforeVerification) const SizedBox(height: 4),
      ],
    );
  }
}

class _BannerImage extends StatelessWidget {
  const _BannerImage({required this.banner});

  final HomeBanner banner;

  @override
  Widget build(BuildContext context) {
    final title = banner.title(context.l10n);
    final network = Uri.parse(banner.image).isScheme('https');
    final image = network
        ? NetworkImage(banner.image)
        : AssetImage(banner.image) as ImageProvider;
    return Semantics(
      label: title,
      button: true,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () => context.push('/home/banner/${banner.id}'),
        child: ExcludeSemantics(
          child: Stack(
            fit: StackFit.expand,
            children: [
              if (banner.id == 'fund-campaign')
                HomeFundCampaignBanner(image: banner.image)
              else
                Image(
                  image: image,
                  fit: BoxFit.cover,
                  errorBuilder: (_, _, _) => Center(child: Text(title)),
                ),
              Positioned(
                right: 16,
                bottom: 12,
                child: DecoratedBox(
                  decoration: ShapeDecoration(
                    color: context.appColors.brandPrimary,
                    shape: StadiumBorder(
                      side: BorderSide(color: context.appColors.brandWhite),
                    ),
                  ),
                  child: Align(
                    widthFactor: 1,
                    heightFactor: 1.5,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 2,
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            context.l10n.corpDetailExpand,
                            style: context.appTextTheme.bodyStrong.copyWith(
                              color: context.appColors.brandWhite,
                              fontSize: 12,
                            ),
                          ),
                          Icon(
                            Icons.chevron_right,
                            size: 16,
                            color: context.appColors.brandWhite,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
