import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fundex/features/hotel_booking/presentation/pages/hotel_detail_page.dart';
import 'package:fundex/features/hotel_booking/presentation/widgets/hotel_home_card.dart';
import 'package:fundex/features/hotel_booking/presentation/widgets/hotel_search_conditions_sheet.dart';
import 'package:fundex/features/hotel_booking/presentation/widgets/hotel_state_views.dart';
import 'package:fundex/features/hotel_booking/presentation/widgets/hotel_search_feedback.dart';
import 'package:fundex/l10n/app_localizations.dart';
import 'package:fundex/preview/hotel_preview.dart';
import 'package:fundex/preview/hotel_preview_repository.dart';

void main() {
  testWidgets('room quota is checked only when the search is submitted', (
    tester,
  ) async {
    await tester.binding.setSurfaceSize(const Size(390, 844));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    await tester.pumpWidget(const HotelPreview(page: HotelPreviewPage.search));
    await tester.pumpAndSettle();
    final sheet = find.byType(HotelSearchConditionsSheet);
    final l = AppLocalizations.of(tester.element(sheet));
    await tester.tap(find.text(l.hotelGuestFieldLabel));
    await tester.pumpAndSettle();
    for (var i = 0; i < 2; i++) {
      await tester.tap(find.byIcon(Icons.add_rounded).last);
      await tester.pumpAndSettle();
    }
    await tester.tap(find.text(l.commonApply));
    await tester.pumpAndSettle();
    expect(find.text(l.hotelGuestDetailedSummary(2, 0, 3)), findsOneWidget);
    expect(find.byType(HotelQuotaNotice), findsNothing);
    await tester.tap(
      find.descendant(of: sheet, matching: find.byType(FilledButton)),
    );
    await tester.pumpAndSettle();
    expect(find.byType(HotelQuotaNotice), findsOneWidget);
    expect(find.byType(HotelHomeCard), findsNothing);
  });

  for (final page in HotelPreviewPage.values) {
    testWidgets('hotel preview ${page.name}', (tester) async {
      await tester.binding.setSurfaceSize(const Size(390, 844));
      addTearDown(() => tester.binding.setSurfaceSize(null));
      await tester.pumpWidget(HotelPreview(page: page));
      await tester.pumpAndSettle();
      switch (page) {
        case HotelPreviewPage.home:
          expect(find.byType(HotelHomeCard), findsWidgets);
          await tester.tap(find.byType(HotelHomeCard).first);
          await tester.pumpAndSettle();
          expect(find.byType(HotelDetailSession), findsOneWidget);
        case HotelPreviewPage.search:
          expect(find.byType(HotelSearchConditionsSheet), findsOneWidget);
          final sheet = find.byType(HotelSearchConditionsSheet);
          final l = AppLocalizations.of(tester.element(sheet));
          await tester.tap(find.text(l.hotelDestinationLabel));
          await tester.pumpAndSettle();
          await tester.tap(find.text(l.hotelAreaOsaka));
          await tester.pumpAndSettle();
          await tester.tap(
            find.descendant(of: sheet, matching: find.byType(FilledButton)),
          );
          await tester.pumpAndSettle();
          expect(sheet, findsNothing);
          expect(
            tester.widget<HotelHomeCard>(find.byType(HotelHomeCard)).hotel.area,
            'osaka',
          );
        case HotelPreviewPage.results:
          expect(
            tester
                .widget<HotelHomeCard>(find.byType(HotelHomeCard).first)
                .hotel
                .area,
            'kyoto',
          );
        case HotelPreviewPage.empty:
          expect(find.byType(HotelNoRooms), findsOneWidget);
          final l = AppLocalizations.of(
            tester.element(find.byType(HotelNoRooms)),
          );
          await tester.tap(find.text(l.hotelChangeCriteria));
          await tester.pumpAndSettle();
          final sheet = tester.widget<HotelSearchConditionsSheet>(
            find.byType(HotelSearchConditionsSheet),
          );
          expect(sheet.criteria.area, 'nagano');
          expect(sheet.criteria.buildingCode, '1');
        case HotelPreviewPage.quota:
          final notice = find.byType(HotelQuotaNotice);
          final l = AppLocalizations.of(tester.element(notice));
          expect(find.byType(HotelNoRooms), findsNothing);
          expect(find.byType(HotelHomeCard), findsNothing);
          expect(find.text(l.hotelQuotaMaximum(3)), findsOneWidget);
          expect(find.text(l.hotelSummaryRooms(1)), findsOneWidget);
          final manage = find.text(l.hotelQuotaManagement);
          await tester.ensureVisible(manage);
          await tester.tap(manage);
          await tester.pumpAndSettle();
          expect(find.text(l.myPageShortcutMiles), findsOneWidget);
          await tester.tap(find.byIcon(Icons.arrow_back_rounded));
          await tester.pumpAndSettle();
          await tester.ensureVisible(find.text(l.hotelChangeCriteria));
          await tester.tap(find.text(l.hotelChangeCriteria));
          await tester.pumpAndSettle();
          expect(
            tester
                .widget<HotelSearchConditionsSheet>(
                  find.byType(HotelSearchConditionsSheet),
                )
                .criteria
                .roomCount,
            3,
          );
          await tester.tap(find.text(l.hotelGuestFieldLabel));
          await tester.pumpAndSettle();
          await tester.tap(find.byIcon(Icons.remove_rounded).last);
          await tester.pumpAndSettle();
          expect(
            tester
                .widget<IconButton>(
                  find.ancestor(
                    of: find.byIcon(Icons.add_rounded).last,
                    matching: find.byType(IconButton),
                  ),
                )
                .onPressed,
            isNotNull,
          );
          await tester.tap(find.text(l.commonApply));
          await tester.pumpAndSettle();
          await tester.tap(
            find.descendant(
              of: find.byType(HotelSearchConditionsSheet),
              matching: find.byType(FilledButton),
            ),
          );
          await tester.pumpAndSettle();
          expect(notice, findsNothing);
          expect(find.byType(HotelHomeCard), findsWidgets);
        case HotelPreviewPage.error:
          tester
              .widget<HotelInlineErrorNotice>(
                find.byType(HotelInlineErrorNotice),
              )
              .onRetry();
          await tester.pumpAndSettle();
          expect(find.byType(HotelHomeCard), findsWidgets);
        case HotelPreviewPage.detail:
          expect(find.byType(HotelDetailSession), findsOneWidget);
      }
      expect(tester.takeException(), isNull);
    });
  }
}
