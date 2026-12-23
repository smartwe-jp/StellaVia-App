import '../../domain/repositories/verification_entry_repository.dart';

enum PersonalReviewStatus { pending, rejected, approved }

PersonalReviewStatus? personalReviewStatus(VerificationEntry entry) {
  if (entry.kind != VerificationEntryKind.personal) return null;
  return switch (entry.personalStatus) {
    2 || 5 => PersonalReviewStatus.pending,
    3 => PersonalReviewStatus.rejected,
    4 => PersonalReviewStatus.approved,
    _ => null,
  };
}

String? reviewTimeLabel(String? raw) {
  final value = raw?.trim() ?? '';
  if (value.isEmpty) return null;
  final time = switch (value.length) {
    10 || 13 when RegExp(r'^\d+$').hasMatch(value) =>
      DateTime.fromMillisecondsSinceEpoch(
        int.parse(value) * (value.length == 10 ? 1000 : 1),
      ),
    _ => DateTime.tryParse(value)?.toLocal(),
  };
  if (time == null || time.year < 1971) return null;
  String two(int n) => n.toString().padLeft(2, '0');
  final date = '${two(time.month)}/${two(time.day)}';
  return value.length == 10 && value.contains('-')
      ? date
      : '$date ${two(time.hour)}:${two(time.minute)}';
}
