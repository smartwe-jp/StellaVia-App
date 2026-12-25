import 'package:core_ui_kit/core_ui_kit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../app/localization/app_localizations_ext.dart';
import '../features/home/presentation/controllers/home_resource_controller.dart';
import '../features/home/presentation/providers/home_miles_providers.dart';
import '../features/host_miles/domain/entities/host_miles_models.dart';
import '../features/investment/domain/entities/fund_project.dart';
import '../features/investment/presentation/pages/fund_lottery_apply/fund_application_success.dart';
import '../features/investment/presentation/pages/fund_lottery_apply/fund_lottery_apply_amount_step.dart';
import '../features/investment/presentation/pages/fund_lottery_apply/fund_lottery_apply_confirm_step.dart';
import '../features/investment/presentation/pages/fund_lottery_apply/fund_lottery_apply_documents_step.dart';
import '../features/investment/presentation/support/fund_lottery_apply_models.dart';
import '../features/investment/presentation/support/fund_lottery_apply_step.dart';
import '../features/investment/presentation/widgets/fund_application_layout.dart';
import '../l10n/app_localizations.dart';

const _pages = {
  '20-04': FundLotteryApplyStep.contractDocuments,
  '20-05': FundLotteryApplyStep.amountInput,
  '20-06': FundLotteryApplyStep.confirmApplication,
  '20-07': FundLotteryApplyStep.submitted,
};

// No app bootstrap, authentication, repositories or transaction routes.
class FundApplicationPreview extends StatelessWidget {
  const FundApplicationPreview({super.key, required this.page});
  final String page;

  @override
  Widget build(BuildContext context) {
    const locale = Locale('ja');
    final start =
        _pages[page] ?? (throw ArgumentError.value(page, 'FUND_APPLY_PAGE'));
    return ProviderScope(
      overrides: [
        homeMilesRulesProvider.overrideWith(
          (ref) => HomeResourceController<List<HostMilesTierRule>>(
            () async => const [HostMilesTierRule(minAum: 0, pointRate: .005)],
          )..refresh(),
        ),
      ],
      child: MaterialApp(
        locale: locale,
        theme: AppThemeFactory.light(locale: locale),
        supportedLocales: AppLocalizations.supportedLocales,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        home: _PreviewFlow(start: start),
      ),
    );
  }
}

class _PreviewFlow extends StatefulWidget {
  const _PreviewFlow({required this.start});
  final FundLotteryApplyStep start;

  @override
  State<_PreviewFlow> createState() => _PreviewFlowState();
}

class _PreviewFlowState extends State<_PreviewFlow> {
  static const _unit = 10000, _maximum = 100;
  static const _project = FundProject(
    id: 'preview',
    projectName: 'STELLAVIA BAY 横浜ファンド (SAMPLE)',
    investmentPeriod: '12ヶ月',
    expectedDistributionRatioMin: .08,
    gainType: 'INCOME_GAIN',
    offeringMethod: '非先着式',
    pdfDocuments: [
      FundProjectPdfDocument(
        type: 1,
        description: '契約成立前書面',
        urls: [FundProjectPdfUrl(url: 'sample:1')],
      ),
      FundProjectPdfDocument(
        type: 2,
        description: '電子取引に係る重要事項説明書',
        urls: [FundProjectPdfUrl(url: 'sample:2')],
      ),
      FundProjectPdfDocument(
        type: 3,
        description: '契約成立時書面',
        urls: [FundProjectPdfUrl(url: 'sample:3')],
      ),
    ],
  );
  final _documents = applicationDocuments(_project, (i) => 'PDF $i');
  final _confirmed = <ApplicationDocument>{};
  late FundLotteryApplyStep _step;
  late bool _agreed;
  late final TextEditingController _controller;
  int _units = 10;
  bool _menu = false;

  @override
  void initState() {
    super.initState();
    _step = widget.start;
    _agreed = !_step.isFirst;
    if (_agreed) _confirmed.addAll(_documents);
    _controller = TextEditingController(text: '$_units')..addListener(_edit);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _edit() {
    final n = int.tryParse(_controller.text) ?? 0;
    if (n > _maximum) {
      _select(n);
    } else if (n != _units) {
      setState(() => _units = n);
    }
  }

  void _select(int n) {
    final l = context.l10n;
    if (n < 1 || n > _maximum) {
      AppNotice.show(
        context,
        message: n < 1
            ? l.lotteryApplyStep1MinimumUnitsNotice('1')
            : l.lotteryApplyStep1MaximumUnitsNotice('$_maximum'),
      );
    }
    final text = n.clamp(1, _maximum).toString();
    _controller.value = TextEditingValue(
      text: text,
      selection: TextSelection.collapsed(offset: text.length),
    );
  }

  void _showMenu() => setState(() => _menu = true);
  void _go(FundLotteryApplyStep step) {
    FocusManager.instance.primaryFocus?.unfocus();
    setState(() => _step = step);
  }

  void _back() {
    if (_step.isFirst || _step == FundLotteryApplyStep.submitted) {
      _showMenu();
    } else {
      _go(_step.previous!);
    }
  }

  Future<void> _open(ApplicationDocument doc) async {
    final l = context.l10n;
    final review = _step.isFirst;
    final accepted = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(doc.title),
        content: Text(l.fundApplyPreviewHint),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(l.commonClose),
          ),
          if (review)
            TextButton(
              onPressed: () => Navigator.pop(context, true),
              child: Text(l.fundApplyReviewed),
            ),
        ],
      ),
    );
    if (mounted && accepted == true) setState(() => _confirmed.add(doc));
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    if (_menu) {
      final labels = [
        l.fundApplyDocs,
        l.fundApplyUnits,
        l.fundApplyReview,
        l.fundApplyDone,
      ];
      return Scaffold(
        body: SafeArea(
          child: ListView(
            padding: const EdgeInsets.all(20),
            children: [
              Text(l.fundApplyPreviewHint),
              for (final entry in _pages.entries)
                ListTile(
                  title: Text('${entry.key}  ${labels[entry.value.index]}'),
                  onTap: () => Navigator.pushReplacement(
                    context,
                    MaterialPageRoute<void>(
                      builder: (_) => _PreviewFlow(start: entry.value),
                    ),
                  ),
                ),
            ],
          ),
        ),
      );
    }
    final done = _step == FundLotteryApplyStep.submitted;
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) _back();
      },
      child: Scaffold(
        backgroundColor: context.appColors.surface,
        appBar: AppNavigationBar.standardBack(
          context,
          title: l.fundApplyTitle,
          onBack: done ? null : _back,
        ),
        body: Column(
          children: [
            if (!done) FundApplicationProgress(index: _step.index),
            Expanded(
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 220),
                switchInCurve: Curves.easeOutCubic,
                switchOutCurve: Curves.easeInCubic,
                child: switch (_step) {
                  FundLotteryApplyStep.contractDocuments =>
                    FundLotteryApplyDocumentsStep(
                      documents: _documents,
                      confirmed: _confirmed,
                      onOpen: _open,
                      agreed: _agreed,
                      onAgreement: _documents.every(_confirmed.contains)
                          ? (v) => setState(() => _agreed = v)
                          : null,
                      onNext: _agreed
                          ? () => _go(FundLotteryApplyStep.amountInput)
                          : null,
                    ),
                  FundLotteryApplyStep.amountInput =>
                    FundLotteryApplyAmountStep(
                      project: _project,
                      units: _units,
                      unitAmount: _unit,
                      maximum: _maximum,
                      controller: _controller,
                      onIncrease: () => _select(_units + 1),
                      onDecrease: () => _select(_units - 1),
                      onSelect: _select,
                      onNext: _units > 0
                          ? () => _go(FundLotteryApplyStep.confirmApplication)
                          : null,
                    ),
                  FundLotteryApplyStep.confirmApplication =>
                    FundLotteryApplyConfirmStep(
                      project: _project,
                      units: _units,
                      unitAmount: _unit,
                      isSubmitting: false,
                      onApply: () => _go(FundLotteryApplyStep.submitted),
                    ),
                  FundLotteryApplyStep.submitted => FundApplicationSuccess(
                    firstCome: false,
                    documents: applicationReceiptDocuments(_documents),
                    onOpen: _open,
                    onManage: _showMenu,
                    onHome: _showMenu,
                  ),
                  _ => throw StateError('Unsupported preview step'),
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
