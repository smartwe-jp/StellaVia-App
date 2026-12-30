import 'package:unorm_dart/unorm_dart.dart' as unicode;

const popularBanks = {
  '0001': 'みずほ銀行',
  '0005': '三菱UFJ銀行',
  '0009': '三井住友銀行',
  '0010': 'りそな銀行',
  '9900': 'ゆうちょ銀行',
  '0310': 'GMOあおぞらネット銀行',
  '0033': 'PayPay銀行',
};

String _key(String input) {
  final text = unicode.nfkc(input).toLowerCase();
  return String.fromCharCodes(
        text.runes.map((c) => c >= 0x30a1 && c <= 0x30f6 ? c - 96 : c),
      )
      .replaceAllMapped(
        RegExp('[ぁぃぅぇぉっゃゅょゎ]'),
        (m) => 'あいうえおつやゆよわ'['ぁぃぅぇぉっゃゅょゎ'.indexOf(m[0]!)],
      )
      .replaceAll(RegExp(r'[\s‐ー・.－-]+'), '');
}

class BankLocation {
  BankLocation(this.code, this.name, {this.reading = '', this.roman = ''});
  final String code;
  final String name;
  final String reading;
  final String roman;
  late final _name = _key(name);
  late final _reading = _key(reading);
  late final _roman = _key(roman);

  int score(String q) {
    if (q.padLeft(code.length, '0') == code) return 100;
    if (code.startsWith(q)) return 90;
    if (_name == q || _reading == q) return 85;
    if (code.contains(q)) return 70;
    if (_name.startsWith(q) || _reading.startsWith(q)) return 60;
    if (_roman.startsWith(q)) return 55;
    if (_name.contains(q) || _reading.contains(q) || _roman.contains(q)) {
      return 40;
    }
    return 0;
  }
}

class JapaneseBankDirectory {
  JapaneseBankDirectory(this.banks, this.branches);
  final List<BankLocation> banks;
  final Map<String, List<BankLocation>> branches;

  static final _suffix = RegExp(r'銀行$');
  late final _byName = {
    for (final entry in banks) entry._name.replaceFirst(_suffix, ''): entry,
  };

  BankLocation? resolve(String name) {
    if (name.trim().isEmpty) return null;
    return _byName[_key(name).replaceFirst(_suffix, '')];
  }

  List<BankLocation> search(String text, {String? bankCode}) {
    final q = _key(bankCode == null ? text : text.replaceAll('支店', ''));
    if (q.isEmpty) return const [];
    final entries = bankCode == null
        ? banks
        : branches[bankCode] ?? const <BankLocation>[];
    final ranked = <(int, BankLocation)>[];
    for (final entry in entries) {
      final score = entry.score(q);
      if (score > 0) ranked.add((score, entry));
    }
    ranked.sort(
      (a, b) =>
          a.$1 == b.$1 ? a.$2.code.compareTo(b.$2.code) : b.$1.compareTo(a.$1),
    );
    return ranked.take(bankCode == null ? 30 : 40).map((e) => e.$2).toList();
  }
}
