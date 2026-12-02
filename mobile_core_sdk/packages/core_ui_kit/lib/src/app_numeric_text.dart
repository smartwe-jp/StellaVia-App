import 'package:flutter/widgets.dart';

/// Emphasizes numbers while preserving the localized order of units and words.
class AppNumericText extends StatelessWidget {
  const AppNumericText(
    this.value, {
    super.key,
    required this.numberStyle,
    required this.unitStyle,
    this.textAlign,
  });
  final String value;
  final TextStyle numberStyle, unitStyle;
  final TextAlign? textAlign;
  static final _numbers = RegExp(r'[0-9０-９]+(?:[.,，．][0-9０-９]+)*');
  @override
  Widget build(BuildContext context) {
    final spans = <TextSpan>[];
    value.splitMapJoin(
      _numbers,
      onMatch: (match) {
        spans.add(TextSpan(text: match[0], style: numberStyle));
        return '';
      },
      onNonMatch: (part) {
        spans.add(TextSpan(text: part));
        return '';
      },
    );
    return Text.rich(
      TextSpan(style: unitStyle, children: spans),
      textAlign: textAlign,
    );
  }
}
