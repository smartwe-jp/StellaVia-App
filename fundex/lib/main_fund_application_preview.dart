import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';

import 'preview/fund_application_preview.dart';

void main() {
  if (!kDebugMode) throw UnsupportedError('Debug preview only');
  const page = String.fromEnvironment('FUND_APPLY_PAGE', defaultValue: '20-04');
  runApp(const FundApplicationPreview(page: page));
}
