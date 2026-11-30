import 'dart:convert';
import 'dart:io';
import 'dart:ui' as ui;
import 'package:core_ui_kit/core_ui_kit.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fundex/features/home/presentation/controllers/home_resource_controller.dart';
import 'package:fundex/features/home/presentation/providers/home_miles_providers.dart';
import 'package:fundex/features/home/presentation/widgets/home_redesign_header.dart';
import 'package:fundex/features/home/presentation/widgets/home_service_banners.dart';
import 'package:fundex/features/home/presentation/widgets/home_unverified_member.dart';
import 'package:fundex/features/home/presentation/widgets/home_verification_reminder.dart';
import 'package:fundex/features/host_miles/domain/entities/host_miles_models.dart';
import 'package:fundex/features/member_profile/domain/repositories/verification_entry_repository.dart';
import 'package:fundex/features/member_profile/presentation/controllers/mypage_membership_controller.dart';
import 'package:fundex/features/member_profile/presentation/providers/member_profile_providers.dart';
import 'package:fundex/features/member_profile/presentation/providers/mypage_membership_providers.dart';
import 'package:fundex/l10n/app_localizations.dart';

void main() {
  testWidgets(
    '02-2 shows the campaign, verification prompt, member and shortcuts',
    (t) async {
      for (final entry
          in jsonDecode(await rootBundle.loadString('FontManifest.json'))
              as List) {
        final loader = FontLoader(entry['family']);
        for (final font in entry['fonts']) {
          loader.addFont(rootBundle.load(font['asset']));
        }
        await loader.load();
      }
      final capture = GlobalKey();
      t.view.devicePixelRatio = 1;
      t.view.physicalSize = const Size(390, 620);
      addTearDown(t.view.resetPhysicalSize);
      addTearDown(t.view.resetDevicePixelRatio);
      await t.pumpWidget(
        ProviderScope(
          overrides: [
            homeMilesRulesProvider.overrideWith(
              (_) => HomeResourceController<List<HostMilesTierRule>>(
                () async => [],
              ),
            ),
            myPageTierProvider.overrideWith(
              (_) => MyPageMembershipController<HostMilesTier>(
                () async => const HostMilesTier(currentTier: 'REGULAR'),
              )..refresh(),
            ),
            memberBasicProfileProvider.overrideWithValue(
              const MemberBasicProfile(
                familyName: '宿主',
                givenName: '太郎',
                familyNameKana: '',
                givenNameKana: '',
                familyNameEn: '',
                givenNameEn: '',
                username: '',
                email: '',
                phone: '',
                sex: null,
              ),
            ),
            homeVerificationReminderProvider.overrideWith(
              (_) async =>
                  const VerificationEntry(VerificationEntryKind.choice),
            ),
          ],
          child: MaterialApp(
            locale: const Locale('ja'),
            theme: AppThemeFactory.light(locale: const Locale('ja')),
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            home: Scaffold(
              body: RepaintBoundary(
                key: capture,
                child: Material(
                  child: ListView(
                    children: [
                      HomeRedesignHeader(
                        beforeVerification: true,
                        isAuthenticated: true,
                        unreadCount: 2,
                        onLogin: () {},
                        onSettings: () {},
                        onNotifications: () {},
                      ),
                      const HomeServiceBanners(beforeVerification: true),
                      const Padding(
                        padding: EdgeInsets.fromLTRB(20, 12, 20, 0),
                        child: HomeUnverifiedMember(),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      );
      await t.runAsync(
        () => precacheImage(
          const AssetImage('assets/images/home-unverified-campaign.jpg'),
          t.element(find.byType(HomeUnverifiedMember)),
        ),
      );
      await t.pumpAndSettle();
      expect(
        find
            .text(
              AppLocalizations.of(
                t.element(find.byType(HomeServiceBanners)),
              ).homeFundCampaign,
            )
            .hitTestable(),
        findsOneWidget,
      );
      expect(find.text('宿主 太郎 さま'), findsOneWidget);
      expect(find.text('REGULAR'), findsOneWidget);
      expect(
        t.getTopLeft(find.text('本人確認を完了してください')).dy,
        lessThan(t.getTopLeft(find.text('ファンドを探す')).dy),
      );
      expect(
        t.getTopLeft(find.text('予約を確認')).dy,
        t.getTopLeft(find.text('保有ファンドを確認')).dy,
      );
      final output = Platform.environment['HOME_UNVERIFIED_PREVIEW'];
      if (output != null) {
        final boundary =
            capture.currentContext!.findRenderObject()!
                as RenderRepaintBoundary;
        await t.runAsync(() async {
          final image = await boundary.toImage();
          final bytes = await image.toByteData(format: ui.ImageByteFormat.png);
          await File(output).writeAsBytes(bytes!.buffer.asUint8List());
          image.dispose();
        });
      }
      await t.pumpWidget(const SizedBox());
    },
  );
}
