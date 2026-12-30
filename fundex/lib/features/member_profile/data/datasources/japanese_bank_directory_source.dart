import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import '../../domain/entities/japanese_bank_directory.dart';

Future<JapaneseBankDirectory> loadJapaneseBankDirectory(Uri origin) async {
  // Public web assets. Never send session headers or user searches.
  final client = Dio(BaseOptions(responseType: ResponseType.plain));
  Future<String> read(String path) async {
    final result = await client.getUri<String>(
      origin.resolve('/data/$path.json'),
    );
    return result.data!;
  }

  try {
    final data = await Future.wait([
      read('jp-banks'),
      read('jp-bank-branches'),
    ]).timeout(const Duration(seconds: 6));
    return await compute(parseJapaneseBankDirectory, data);
  } catch (_) {
    final local = await Future.wait([
      rootBundle.loadString('assets/content/jp-banks.json'),
      rootBundle.loadString('assets/content/jp_bank_branches.json'),
    ]);
    return compute(parseJapaneseBankDirectory, local);
  } finally {
    client.close(force: true);
  }
}

JapaneseBankDirectory parseJapaneseBankDirectory(List<String> files) {
  final banks = jsonDecode(files.first) as List;
  final branches = jsonDecode(files.last) as Map<String, dynamic>;
  final suffix = RegExp(r'(銀行|金庫|組合|農協|漁協|信連|労金|連|庫)$');
  final entries = <BankLocation>[];
  final offices = <String, List<BankLocation>>{};
  for (final row in banks) {
    final code = row['code'].toString().padLeft(4, '0');
    final name = (row['name'] as String).trim();
    if (name.isEmpty || !RegExp(r'^\d{4}$').hasMatch(code)) continue;
    final label =
        popularBanks[code] ?? (suffix.hasMatch(name) ? name : '$name銀行');
    entries.add(
      BankLocation(
        code,
        label,
        reading: row['hira'] ?? row['kana'] ?? '',
        roman: row['roma'] ?? '',
      ),
    );
    offices[code] = [
      for (final branch in branches[code] as List? ?? const [])
        BankLocation(
          branch['code'].toString().padLeft(3, '0'),
          branch['name'] as String,
          reading: branch['hira'] ?? '',
        ),
    ];
  }
  if (entries.isEmpty || !offices.values.any((list) => list.isNotEmpty)) {
    throw const FormatException('Empty bank directory');
  }
  return JapaneseBankDirectory(entries, offices);
}
