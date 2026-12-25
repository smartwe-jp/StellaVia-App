import 'package:core_ui_kit/core_ui_kit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../app/localization/app_localizations_ext.dart';
import '../../domain/entities/corporate_form_draft.dart';
import '../../domain/entities/investor_intent.dart';
import '../providers/corporate_draft_providers.dart';
import 'corporate_form_page.dart';
import '../../domain/repositories/verification_entry_repository.dart';
import '../providers/verification_entry_provider.dart';
import '../widgets/verification_entry_content.dart';
import '../widgets/corporate_flow_scaffold.dart';
import 'corporate_verification_modal.dart';
import 'corporate_progress_page.dart';
import '../widgets/corporate_verified_content.dart';
import '../widgets/verification_entry_scaffold.dart';
import 'member_profile_overview_page.dart';
import 'personal_review_modal.dart';
import 'personal_verification_complete_page.dart';
import '../providers/personal_registration_bonus_provider.dart';
import '../support/personal_review_status.dart';

class VerificationEntryPage extends ConsumerStatefulWidget {
  const VerificationEntryPage({
    super.key,
    this.initialIntent,
    this.showReviewResult = false,
  });
  final bool showReviewResult;
  final InvestorIntent? initialIntent;
  @override
  ConsumerState<VerificationEntryPage> createState() =>
      _VerificationEntryPageState();
}

class _VerificationEntryPageState extends ConsumerState<VerificationEntryPage> {
  // Keep this flag across entry refreshes when returning from either flow.
  bool _checked = false;
  InvestorIntent? _selected;

  Future<void> _open(
    VerificationEntry entry,
    InvestorIntent intent, {
    CorporateFormDraft? registrationDraft,
  }) async {
    if (registrationDraft != null) {
      await CorporateFormPage.start(
        context,
        registrationDraft,
        fromRegistration: true,
      );
    } else if (intent == InvestorIntent.corporate) {
      await openCorporateVerification(context, entry);
    } else {
      await context.push('/member-profile/onboarding');
    }
    if (mounted) ref.invalidate(verificationEntryProvider);
  }

  Future<void> _restore(VerificationEntry entry) async {
    if (!mounted) return;
    final intent = await ref
        .read(investorIntentStoreProvider)
        .resolve(entry, initial: widget.initialIntent);
    if (!mounted ||
        ref.read(verificationEntryProvider).asData?.value != entry) {
      return;
    }
    // Only the registration completion route supplies an explicit intent.
    // Keep the loading screen up until the account's draft is ready.
    CorporateFormDraft? draft;
    final directCorporate =
        widget.initialIntent == InvestorIntent.corporate &&
        intent == InvestorIntent.corporate;
    if (directCorporate) {
      try {
        draft = await restoreCorporateDraft(
          ref,
          initial: () => CorporateFormDraft(companyName: entry.companyName),
        );
      } catch (_) {
        if (mounted) {
          AppNotice.show(context, message: context.l10n.corpDraftLoadFailed);
        }
      }
      if (!mounted ||
          ref.read(verificationEntryProvider).asData?.value != entry) {
        return;
      }
    }
    setState(() {
      _checked = true;
      _selected = intent;
    });
    if (intent == null || ModalRoute.of(context)?.isCurrent != true) return;
    if (directCorporate && draft == null) return;
    await _open(entry, intent, registrationDraft: draft);
  }

  Future<void> _choose(VerificationEntry entry, InvestorIntent intent) async {
    if (_selected != null && intent != _selected) {
      await ref.read(investorIntentStoreProvider).change(entry, intent);
      if (!mounted ||
          ref.read(verificationEntryProvider).asData?.value != entry ||
          ModalRoute.of(context)?.isCurrent != true) {
        return;
      }
      _selected = intent;
    }
    await _open(entry, intent);
  }

  Widget _personalPage(VerificationEntry value) {
    final status = personalReviewStatus(value);
    if (status == null) return const MemberProfileOverviewPage();
    void openDetails() {
      Navigator.of(context).push(
        MaterialPageRoute<void>(
          builder: (_) => const MemberProfileOverviewPage(),
        ),
      );
    }

    if (status == PersonalReviewStatus.approved) {
      if (!widget.showReviewResult) return const MemberProfileOverviewPage();
      final bonus = ref.watch(personalRegistrationBonusProvider);
      return PersonalVerificationCompletePage(
        miles: bonus.asData?.value,
        loading: bonus.isLoading,
        onDetails: openDetails,
        onFunds: () => context.go('/funds'),
      );
    }
    return PersonalReviewModal(
      status: status,
      registerTime: value.registerTime,
      baseinfoTime: value.baseinfoTime,
      onDetails: openDetails,
      onOpen: (path, _) {
        if (path == '/funds' || path.startsWith('/hotel-booking')) {
          context.go(path);
        } else {
          context.push(path);
        }
      },
      onReapply: () async {
        await context.push('/member-profile/onboarding?start=first');
        if (mounted) ref.invalidate(verificationEntryProvider);
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final entry = ref.watch(verificationEntryProvider);
    void refresh() => ref.invalidate(verificationEntryProvider);
    return entry.when(
      skipLoadingOnRefresh: false,
      data: (value) => switch (value.kind) {
        VerificationEntryKind.personal => _personalPage(value),
        VerificationEntryKind.choice when !_checked => _RestoreChoice(
          key: ObjectKey(value),
          onReady: () => _restore(value),
        ),
        VerificationEntryKind.choice => InvestorChoice(
          initialIntent: _selected,
          onPersonal: () => _choose(value, InvestorIntent.personal),
          onCorporate: () => _choose(value, InvestorIntent.corporate),
        ),
        VerificationEntryKind.corporate when value.status == 'CONFIRMED' =>
          VerificationEntryScaffold(
            resultPage: true,
            child: CorporateVerifiedContent(companyName: value.companyName),
          ),
        VerificationEntryKind.corporate when value.status == 'EXPIRED' =>
          CorporateFlowScaffold(
            title: context.l10n.corporateVerificationTitle,
            refresh: refresh,
            child: CorporateExpiredContent(entry: value, onRetry: refresh),
          ),
        VerificationEntryKind.corporate
            when value.status?.isNotEmpty == true && value.status != 'DRAFT' =>
          const CorporateProgressPage(),
        VerificationEntryKind.corporate => CorporateFlowScaffold(
          title: context.l10n.corporateVerificationTitle,
          refresh: refresh,
          child: CorporateEntryContent(
            entry: value,
            key: ValueKey(value.isCorrection),
          ),
        ),
      },
      loading: () => const VerificationEntryScaffold(
        child: Center(child: CircularProgressIndicator()),
      ),
      error: (_, __) => VerificationEntryScaffold(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            Text(context.l10n.uiErrorRequestFailed),
            const SizedBox(height: 16),
            AppButton(label: context.l10n.commonRetry, onPressed: refresh),
          ],
        ),
      ),
    );
  }
}

class _RestoreChoice extends StatefulWidget {
  const _RestoreChoice({super.key, required this.onReady});
  final VoidCallback onReady;
  @override
  State<_RestoreChoice> createState() => _RestoreChoiceState();
}

class _RestoreChoiceState extends State<_RestoreChoice> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) widget.onReady();
    });
  }

  @override
  Widget build(BuildContext context) => const VerificationEntryScaffold(
    child: Center(child: AppLoadingIndicator()),
  );
}
