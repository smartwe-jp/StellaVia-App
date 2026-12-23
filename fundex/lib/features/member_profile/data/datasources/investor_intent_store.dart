import 'dart:convert';

import 'package:core_storage/core_storage.dart';

import '../../domain/entities/investor_intent.dart';
import '../../domain/repositories/verification_entry_repository.dart';

class InvestorIntentStore {
  InvestorIntentStore(this._storage);
  final KeyValueStorage _storage;
  final _session = <String, InvestorIntent>{};

  String? _emailKey(String? email) {
    final value = email?.trim().toLowerCase();
    if (value == null || !value.contains('@')) return null;
    return 'investor.intent.email.${base64Url.encode(utf8.encode(value))}';
  }

  Future<bool> _save(String key, InvestorIntent intent) async {
    _session[key] = intent;
    try {
      await _storage.write(key, intent.name);
      return true;
    } catch (_) {
      // A storage failure must not turn a successful registration into a retry.
      return false;
    }
  }

  Future<InvestorIntent?> _read(String? key) async {
    if (key == null) return null;
    if (_session.containsKey(key)) return _session[key];
    try {
      final name = await _storage.read(key);
      return InvestorIntent.values
          .where((value) => value.name == name)
          .firstOrNull;
    } catch (_) {
      return null;
    }
  }

  Future<void> registered(String email, InvestorIntent intent) async {
    final key = _emailKey(email);
    if (key != null) await _save(key, intent);
  }

  Future<InvestorIntent?> resolve(
    VerificationEntry entry, {
    InvestorIntent? initial,
  }) async {
    if (entry.kind != VerificationEntryKind.choice) return null;
    final account = entry.intentAccountKey;
    final key = account == null ? null : 'investor.intent.account.$account';
    final email = _emailKey(entry.intentEmail);
    final saved = await _read(key);
    if (initial == null && saved != null) return saved;
    final pending = await _read(email);
    final intent = initial ?? pending;
    if (intent == null) return null;
    if (key != null && await _save(key, intent)) {
      if (email != null && pending != null) {
        _session.remove(email);
        try {
          await _storage.remove(email);
        } catch (_) {
          // The registered email still identifies this preference.
        }
      }
    }
    return intent;
  }

  Future<void> change(VerificationEntry entry, InvestorIntent intent) async {
    if (entry.kind != VerificationEntryKind.choice) return;
    final account = entry.intentAccountKey;
    final key = account == null
        ? _emailKey(entry.intentEmail)
        : 'investor.intent.account.$account';
    if (key != null) await _save(key, intent);
  }
}
