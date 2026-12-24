import 'package:core_ui_kit/core_ui_kit.dart';
import 'dart:async';

import 'package:core_identity_auth/core_identity_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fundex/features/auth/presentation/providers/identity_auth_sdk_providers.dart';
import 'package:fundex/l10n/app_localizations.dart';
import 'package:fundex/preview/verification_liveness_preview.dart';

class _Collector implements LivenessCollector {
  final calls = <Completer<LivenessCollectResult>>[];
  @override
  Future<LivenessCollectResult> collect() {
    final pending = Completer<LivenessCollectResult>();
    calls.add(pending);
    return pending.future;
  }
}

void main() {
  testWidgets('auto collect once, retry locally and wait for Next', (
    tester,
  ) async {
    final collector = _Collector();
    final outcomes = <bool>[];
    var forbiddenCalls = 0;
    Never forbidden() {
      forbiddenCalls++;
      throw StateError('Unexpected business verification');
    }

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          identityAuthLivenessCollectorProvider.overrideWithValue(collector),
          identityAuthCoordinatorProvider.overrideWith((_) => forbidden()),
          realPersonApiGatewayProvider.overrideWith((_) => forbidden()),
          identityAuthStateStoreProvider.overrideWith((_) => forbidden()),
        ],
        child: MaterialApp(
          locale: const Locale('ja'),
          theme: AppThemeFactory.light(locale: const Locale('ja')),
          supportedLocales: AppLocalizations.supportedLocales,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          home: VerificationLivenessPreview(onFinish: outcomes.add),
        ),
      ),
    );
    await tester.pump();
    final l = AppLocalizations.of(
      tester.element(find.byType(VerificationLivenessPreview)),
    );
    Future<void> tap(String label) async {
      final button = find.text(label);
      await tester.ensureVisible(button);
      await tester.tap(button);
    }

    await tester.pump();
    expect(outcomes, isEmpty);
    expect(collector.calls, hasLength(1));
    collector.calls.single.complete(
      const LivenessCollectResult(photoBase64: ''),
    );
    await tester.pumpAndSettle();
    await tap(l.verificationPreviewSimulateFailure);
    await tap(l.verificationPreviewSimulateSuccess);
    expect(outcomes, [false, true]);
    outcomes.clear();
    expect(find.text(l.commonNext), findsNothing);
    await tap(l.verificationPreviewLiveness);
    collector.calls.last.complete(
      const LivenessCollectResult(photoBase64: 'private-photo'),
    );
    await tester.pumpAndSettle();
    expect(find.text(l.verificationPreviewCaptured), findsOneWidget);
    expect(find.textContaining('private-photo'), findsNothing);
    expect(outcomes, isEmpty);
    await tap(l.commonNext);
    expect(outcomes, [true]);
    expect(forbiddenCalls, 0);
  });
}
