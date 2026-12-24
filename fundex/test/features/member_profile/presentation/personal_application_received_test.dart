import 'package:core_ui_kit/core_ui_kit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fundex/features/guest_onboarding/presentation/providers/welcome_campaign_provider.dart';
import 'package:fundex/features/member_profile/presentation/pages/personal_application_received_page.dart';
import 'package:fundex/l10n/app_localizations.dart';

void main() {
  for (final width in [375.0, 390.0]) {
    testWidgets('pending membership status fits one row at $width', (
      tester,
    ) async {
      await tester.binding.setSurfaceSize(Size(width, 844));
      addTearDown(() => tester.binding.setSurfaceSize(null));
      await tester.pumpWidget(
        ProviderScope(
          overrides: [welcomeCampaignProvider.overrideWith((_) async => null)],
          child: MaterialApp(
            locale: const Locale('ja'),
            theme: AppThemeFactory.light(locale: const Locale('ja')),
            supportedLocales: AppLocalizations.supportedLocales,
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            home: const PersonalApplicationReceivedPage(),
          ),
        ),
      );
      await tester.pumpAndSettle();
      final l = AppLocalizations.of(
        tester.element(find.byType(PersonalApplicationReceivedPage)),
      );
      final label = find.text(l.personalReceivedStatus);
      final status = find.text(l.personalReceivedPending);
      expect(tester.getSize(status).height, lessThan(30));
      expect(tester.getSize(label).height, lessThan(30));
      expect(
        tester.getTopLeft(status).dx,
        greaterThan(tester.getTopRight(label).dx),
      );
      expect(tester.getTopRight(status).dx, lessThanOrEqualTo(width - 33));
      expect(tester.takeException(), isNull);
    });
  }
}
