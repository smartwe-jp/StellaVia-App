import 'package:core_storage/core_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fundex/features/member_profile/data/datasources/investor_intent_store.dart';
import 'package:fundex/features/member_profile/domain/entities/investor_intent.dart';
import 'package:fundex/features/member_profile/domain/repositories/verification_entry_repository.dart';

void main() {
  const entry = VerificationEntry(
    VerificationEntryKind.choice,
    intentAccountKey: 'uid_5',
    intentEmail: 'test@example.com',
  );
  test(
    'deferred verification binds registration to one account and allows changing the selection',
    () async {
      final storage = InMemoryKeyValueStorage();
      final store = InvestorIntentStore(storage);
      expect(await store.resolve(entry), isNull);
      await store.registered(' Test@example.com ', InvestorIntent.corporate);
      const other = VerificationEntry(
        VerificationEntryKind.choice,
        intentAccountKey: 'uid_7',
        intentEmail: 'another@example.com',
      );
      expect(await store.resolve(other), isNull);
      final restored = InvestorIntentStore(storage);
      expect(await restored.resolve(entry), InvestorIntent.corporate);
      const renamed = VerificationEntry(
        VerificationEntryKind.choice,
        intentAccountKey: 'uid_5',
        intentEmail: 'different@example.com',
      );
      expect(
        await InvestorIntentStore(storage).resolve(renamed),
        InvestorIntent.corporate,
      );
      await restored.change(entry, InvestorIntent.personal);
      expect(
        await InvestorIntentStore(storage).resolve(entry),
        InvestorIntent.personal,
      );
      expect(await restored.resolve(other), isNull);
    },
  );
  test(
    'server routing takes priority even with a registration intent',
    () async {
      final store = InvestorIntentStore(InMemoryKeyValueStorage());
      await store.registered('test@example.com', InvestorIntent.corporate);
      for (final kind in [
        VerificationEntryKind.corporate,
        VerificationEntryKind.personal,
      ]) {
        expect(
          await store.resolve(
            VerificationEntry(kind, intentEmail: entry.intentEmail),
            initial: InvestorIntent.personal,
          ),
          isNull,
        );
      }
    },
  );
  test(
    'direct completion works without email in the refreshed profile',
    () async {
      final store = InvestorIntentStore(InMemoryKeyValueStorage());
      const noEmail = VerificationEntry(
        VerificationEntryKind.choice,
        intentAccountKey: 'uid_3',
      );
      expect(
        await store.resolve(noEmail, initial: InvestorIntent.personal),
        InvestorIntent.personal,
      );
      expect(await store.resolve(noEmail), InvestorIntent.personal);
    },
  );
}
