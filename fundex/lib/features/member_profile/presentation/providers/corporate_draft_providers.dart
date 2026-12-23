import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../app/storage/app_storage_providers.dart';
import '../../../auth/presentation/providers/auth_providers.dart';
import '../../data/datasources/corporate_draft_store.dart';
import '../../domain/entities/corporate_form_draft.dart';

final corporateDraftStoreProvider = Provider(
  (ref) => CorporateDraftStore(ref.watch(secureKeyValueStorageProvider)),
);

final corporateDraftAccountProvider = FutureProvider.autoDispose<String>((
  ref,
) async {
  final user = await ref.watch(currentAuthUserProvider.future);
  if (user != null) {
    if (user.userId != null) return 'uid_${user.userId}';
    if (user.memberId != null) return 'member_${user.memberId}';
    for (final (prefix, value) in [
      ('id', user.id),
      ('account', user.accountId),
      ('username', user.username),
      ('email', user.email),
    ]) {
      if (value != null && value.trim().isNotEmpty) {
        return '${prefix}_${value.trim()}';
      }
    }
  }
  throw StateError('Missing signed-in account');
});

/// Keep an open draft only for its owner. Otherwise restore that account's saved
/// application or seed a clean draft from the current verification entry.
Future<CorporateFormDraft> restoreCorporateDraft(
  WidgetRef ref, {
  CorporateFormDraft? current,
  required CorporateFormDraft Function() initial,
}) async {
  final store = ref.read(corporateDraftStoreProvider);
  final account = await ref.read(corporateDraftAccountProvider.future);
  if (current != null && current.localAccountKey == account) return current;
  return await store.read(account) ??
      initial().copyForEditing(correction: false, accountKey: account);
}
