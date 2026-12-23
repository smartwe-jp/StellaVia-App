import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fundex/features/host_miles/domain/entities/host_miles_models.dart';
import 'package:fundex/features/member_profile/presentation/support/mypage_miles_history.dart';
import 'package:fundex/l10n/app_localizations.dart';

void main() {
  test(
    'registration receipt ignores unrelated credits and shows the ledger amount',
    () {
      expect(
        registrationBonusAmount(const [
          HostMilesTransaction(bizType: 'EARN_FIRST_INVEST', amount: 40000),
          HostMilesTransaction(bizType: 'EARN', amount: 3000),
          HostMilesTransaction(bizType: 'EARN_FIRST_IDENTIFY', amount: 1250),
        ]),
        1250,
      );
    },
  );
  test('missing or invalid registration credits never produce a bonus', () {
    expect(registrationBonusAmount(const []), isNull);
    for (final amount in [null, 0, -50, double.nan, double.infinity]) {
      expect(
        registrationBonusAmount([
          HostMilesTransaction(bizType: 'EARN_FIRST_IDENTIFY', amount: amount),
        ]),
        isNull,
      );
    }
  });
  const cases = {
    'EARN': (MilesHistoryKind.earned, true),
    'ISSUE': (MilesHistoryKind.earned, true),
    'EARN_FIRST_INVEST': (MilesHistoryKind.firstInvestEarn, true),
    'EARN_FIRST_IDENTIFY': (MilesHistoryKind.firstIdentifyEarn, true),
    'CONSUME': (MilesHistoryKind.used, false),
    'EXPIRE': (MilesHistoryKind.expired, false),
    'CANCEL_CONSUMED': (MilesHistoryKind.refunded, true),
  };
  for (final entry in cases.entries) {
    test(
      '${entry.key} controls classification and sign regardless of description',
      () {
        for (final amount in [-1234, 1234, 0]) {
          final kind = MilesHistoryKind.of(
            HostMilesTransaction(
              bizType: entry.key,
              typeDescription: entry.value.$2 ? 'expire soon' : 'earn',
              amount: amount,
            ),
          );
          expect(kind, entry.value.$1);
          expect(kind.isCredit, entry.value.$2);
          expect(
            kind.amount(amount, 'en', 'mile'),
            '${entry.value.$2 ? '+' : '−'}${amount == 0 ? '0' : '1,234'}mile',
          );
        }
      },
    );
  }

  test('history types use the requested labels in every locale', () async {
    final labels = {
      const Locale('ja'): [
        '獲得',
        '初回ファンドキャンペーン',
        '投資家登録キャンペーン',
        '利用',
        '失効',
        '返還',
        'その他',
      ],
      const Locale('zh'): ['获得', '首次基金活动', '投资人注册活动', '利用', '过期', '返还', '其他'],
      const Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hant'): [
        '獲得',
        '首次基金活動',
        '投資人註冊活動',
        '利用',
        '過期',
        '返還',
        '其他',
      ],
      const Locale('en'): [
        'Earned',
        'First fund campaign',
        'Investor registration campaign',
        'Used',
        'Expired',
        'Returned',
        'Other',
      ],
    };
    for (final entry in labels.entries) {
      final l = await AppLocalizations.delegate.load(entry.key);
      expect([
        for (final kind in [
          MilesHistoryKind.earned,
          MilesHistoryKind.firstInvestEarn,
          MilesHistoryKind.firstIdentifyEarn,
          MilesHistoryKind.used,
          MilesHistoryKind.expired,
          MilesHistoryKind.refunded,
          MilesHistoryKind.other,
        ])
          kind.label(l),
      ], entry.value);
    }
  });

  test('unknown types remain other regardless of description or amount', () {
    for (final code in [null, '', 'SPEND', 'EARN_NEW']) {
      for (final amount in [-10, 10]) {
        final kind = MilesHistoryKind.of(
          HostMilesTransaction(
            bizType: code,
            typeDescription: 'earn',
            amount: amount,
          ),
        );
        expect(kind, MilesHistoryKind.other);
        expect(kind.amount(amount, 'en', 'mi'), '${amount}mi');
      }
    }
  });
}
