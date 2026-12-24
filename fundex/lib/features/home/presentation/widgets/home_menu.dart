import 'package:core_ui_kit/core_ui_kit.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/localization/app_locale_providers.dart';
import '../../../../app/localization/app_localizations_ext.dart';
import '../../../../app/widgets/stellavia_wordmark.dart';
import '../../../auth/presentation/providers/auth_providers.dart';
import '../../../auth/presentation/support/logout_flow.dart';
import '../../../hotel_booking/presentation/support/hotel_detail_route_args.dart';

enum _Destination {
  features,
  miles,
  funds,
  hotels,
  login,
  register,
  profile,
  logout,
}

Future<void> showHomeMenu(BuildContext context, WidgetRef ref) async {
  final target = await Navigator.of(context, rootNavigator: true)
      .push<_Destination>(
        MaterialPageRoute(
          fullscreenDialog: true,
          builder: (_) => const _HomeMenu(),
        ),
      );
  if (!context.mounted || target == null) return;
  final member = ref.read(isAuthenticatedProvider).valueOrNull == true;
  switch (target) {
    case _Destination.features:
      context.push('/home/banner/features');
    case _Destination.miles:
      context.push('/home/banner/miles');
    case _Destination.funds:
      if (member) {
        context.go('/funds');
      } else {
        context.push('/guest-guide/funds');
      }
    case _Destination.hotels:
      if (member) {
        context.go(hotelMilesTabLocation);
      } else {
        context.push('/guest-guide/hotels');
      }
    case _Destination.login:
      context.push('/login');
    case _Destination.register:
      context.push('/guest-guide/register');
    case _Destination.profile:
      context.go('/profile');
    case _Destination.logout:
      if (member) await performLogout(context, ref);
  }
}

class _HomeMenu extends ConsumerWidget {
  const _HomeMenu();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final member = ref.watch(isAuthenticatedProvider).valueOrNull == true;
    const white = AppColorTokens.brandWhite;
    const purple = AppColorTokens.brandPurple;
    final text = context.appTextTheme;
    void select(_Destination target) => Navigator.pop(context, target);
    void comingSoon() =>
        AppNotice.show(context, message: l.homeFeaturePreparing);
    Widget link(String label, VoidCallback onTap, {bool native = false}) {
      return InkWell(
        onTap: onTap,
        child: Container(
          constraints: const BoxConstraints(minHeight: 54),
          decoration: BoxDecoration(
            border: Border(
              bottom: BorderSide(color: white.withValues(alpha: .2)),
            ),
          ),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  label,
                  style: text.bodyStrong.copyWith(
                    color: white,
                    fontSize: 15,
                    letterSpacing: .3,
                  ),
                ),
              ),
              Icon(
                native ? Icons.arrow_right_alt : Icons.open_in_new,
                size: 18,
                color: white,
              ),
            ],
          ),
        ),
      );
    }

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
        backgroundColor: purple,
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              children: [
                SizedBox(
                  height: 56,
                  child: Row(
                    children: [
                      const SizedBox(width: 4),
                      const Expanded(
                        child: FittedBox(
                          fit: BoxFit.scaleDown,
                          alignment: Alignment.centerLeft,
                          child: StellaviaWordmark(color: white),
                        ),
                      ),
                      IconButton(
                        tooltip: l.commonClose,
                        icon: const Icon(Icons.close, color: white),
                        onPressed: () => Navigator.pop(context),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: ListView(
                    padding: const EdgeInsets.only(top: 28, bottom: 16),
                    children: [
                      link(
                        l.bannerFeatures,
                        () => select(_Destination.features),
                      ),
                      link(
                        l.homeGuestBenefitsTitle,
                        () => select(_Destination.miles),
                      ),
                      link(
                        l.homeMemberFundsTitle,
                        () => select(_Destination.funds),
                        native: true,
                      ),
                      link(
                        l.homeFeaturedHotelsTitle,
                        () => select(_Destination.hotels),
                        native: true,
                      ),
                      link(l.homeMenuNews, comingSoon),
                      link(l.homeMenuAbout, comingSoon),
                      const SizedBox(height: 16),
                      const _MenuLanguages(),
                    ],
                  ),
                ),
                Padding(
                  padding: EdgeInsets.only(
                    bottom: MediaQuery.paddingOf(context).bottom > 0 ? 0 : 16,
                    top: 8,
                  ),
                  child: Row(
                    spacing: 10,
                    children: [
                      Expanded(
                        child: AppButton(
                          variant: AppButtonVariant.secondary,
                          minHeight: 49,
                          label: member ? l.mainTabProfile : l.loginSubmit,
                          style: OutlinedButton.styleFrom(
                            foregroundColor: white,
                            side: const BorderSide(color: white),
                            shape: const StadiumBorder(),
                            backgroundColor: purple,
                          ),
                          onPressed: () => select(
                            member ? _Destination.profile : _Destination.login,
                          ),
                        ),
                      ),
                      Expanded(
                        child: AppButton(
                          minHeight: 49,
                          label: member ? l.homeLogout : l.homeMenuRegister,
                          style: FilledButton.styleFrom(
                            foregroundColor: purple,
                            backgroundColor: white,
                            shape: const StadiumBorder(),
                          ),
                          onPressed: () async {
                            if (!member) {
                              select(_Destination.register);
                              return;
                            }
                            final confirmed = await confirmLogout(context);
                            if (context.mounted && confirmed) {
                              select(_Destination.logout);
                            }
                          },
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _MenuLanguages extends ConsumerWidget {
  const _MenuLanguages();
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final current = Localizations.localeOf(context).languageCode;
    const white = AppColorTokens.brandWhite;
    Widget option(AppLanguage language, String label) {
      final selected = current == language.languageCode;
      return Semantics(
        selected: selected,
        label: language.nativeLabel,
        child: OutlinedButton(
          onPressed: () =>
              ref.read(appLanguageProvider.notifier).setLanguage(language),
          style: OutlinedButton.styleFrom(
            foregroundColor: white,
            backgroundColor: white.withValues(alpha: selected ? .16 : 0),
            side: BorderSide(color: white.withValues(alpha: .32)),
            shape: const CircleBorder(),
            minimumSize: const Size.square(38),
            padding: EdgeInsets.zero,
            textStyle: context.appTextTheme.numericBody.copyWith(fontSize: 13),
          ),
          child: Text(label),
        ),
      );
    }

    return Row(
      children: [
        option(AppLanguage.ja, l.homeMenuJapanese),
        option(AppLanguage.en, l.homeMenuEnglish),
      ],
    );
  }
}
