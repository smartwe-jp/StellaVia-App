import 'package:flutter/widgets.dart';
import 'package:intl/intl.dart';
import 'package:fundex/app/localization/app_localizations_ext.dart';
import '../../domain/entities/fund_project.dart';

bool isFirstComeFund(FundProject project) {
  final method = project.offeringMethod?.trim().toUpperCase();
  return const {
    '先着式',
    '先着順',
    '先着',
    'FIRST_COME',
    'FIRST_COME_FIRST_SERVED',
    'FCFS',
  }.contains(method);
}

String applicationYen(BuildContext context, int amount) {
  final locale = Localizations.localeOf(context);
  if (locale.languageCode == 'en') {
    return NumberFormat.currency(
      locale: locale.toLanguageTag(),
      symbol: '¥',
      decimalDigits: 0,
    ).format(amount);
  }
  return '${NumberFormat.decimalPattern(locale.toLanguageTag()).format(amount)}${context.l10n.myPageChartYenUnit}';
}
