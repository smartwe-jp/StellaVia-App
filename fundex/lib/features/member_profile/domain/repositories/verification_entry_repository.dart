import '../entities/corporate_form_draft.dart';

enum VerificationEntryKind { personal, choice, corporate }

enum CorporateMailAction {
  sent('CUSTOMER_MAILED'),
  received('RECEIVED');

  const CorporateMailAction(this.code);
  final String code;
}

class CorporateAuditEvent {
  const CorporateAuditEvent(
    this.action, {
    this.createdAt,
    this.customerMessage,
    this.id,
  });
  final String action;
  final DateTime? createdAt;
  final String? customerMessage;
  final int? id;
}

class VerificationEntry {
  const VerificationEntry(
    this.kind, {
    this.companyName,
    this.personalStatus,
    this.registerTime,
    this.baseinfoTime,
    this.intentAccountKey,
    this.intentEmail,
    this.submittedForm,
    this.status,
    this.hasRegisteredBank = false,
    this.applicationId,
    this.userOps = const {},
    this.auditLogs = const [],
  });
  final VerificationEntryKind kind;
  final int? personalStatus;
  final String? registerTime, baseinfoTime;
  final String? intentAccountKey, intentEmail;
  final CorporateFormDraft? submittedForm;
  bool get canCorrect =>
      kind == VerificationEntryKind.corporate &&
      const {
        'DRAFT',
        'SUBMITTED',
        'EXPIRED',
        'REJECTED',
        'CONFIRMED',
      }.contains(status);
  final String? companyName;
  final String? status;
  final int? applicationId;
  final bool hasRegisteredBank;
  final Set<String> userOps;
  final List<CorporateAuditEvent> auditLogs;
  CorporateFormDraft? correctionDraft() =>
      canCorrect ? submittedForm?.copyForEditing(correction: true) : null;

  bool get isCorrection =>
      hasRegisteredBank ||
      const {'SUBMITTED', 'REJECTED', 'EXPIRED', 'CONFIRMED'}.contains(status);
}

/// A correction was sent, but the server's acknowledgement was not received.
abstract interface class UnconfirmedCorporateCorrection implements Exception {
  bool confirmedBy(VerificationEntry detail);
}

abstract interface class VerificationEntryRepository {
  Future<VerificationEntry> load({bool afterSubmission = false});
  Future<void> review({
    required int id,
    required CorporateMailAction action,
    required String message,
  });
  Future<void> submit(
    CorporateFormDraft draft, {
    required bool antiSocial,
    required bool mail,
  });
}
