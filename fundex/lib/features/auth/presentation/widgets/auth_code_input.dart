import 'package:core_ui_kit/core_ui_kit.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../../app/localization/app_localizations_ext.dart';

class AuthCodeInput extends StatelessWidget {
  const AuthCodeInput({
    super.key,
    required this.controller,
    required this.inputKey,
    this.enabled = true,
    this.autofocus = false,
    this.inputFormatters,
    this.fixedLength,
    required this.onChanged,
  });

  final Key inputKey;
  final int? fixedLength;
  final bool enabled, autofocus;
  final List<TextInputFormatter>? inputFormatters;
  final TextEditingController controller;
  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final style = Theme.of(context).textTheme.headlineMedium?.copyWith(
      color: colors.textPrimary,
      fontWeight: FontWeight.w700,
    );
    // Keep one native input for paste, accessibility and OS code autofill.
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 292),
        child: SizedBox(
          height: 72,
          child: Stack(
            fit: StackFit.expand,
            children: [
              ExcludeSemantics(
                child: ValueListenableBuilder(
                  valueListenable: controller,
                  builder: (context, value, _) {
                    final digits = value.text;
                    // Login can display longer codes. Registration uses fixed slots.
                    final count =
                        fixedLength ?? (digits.length < 4 ? 4 : digits.length);
                    return FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Row(
                        spacing: 12,
                        children: [
                          for (var i = 0; i < count; i++)
                            Container(
                              alignment: Alignment.center,
                              width: 64,
                              height: 72,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(8),
                                border: Border.all(
                                  color: i <= digits.length
                                      ? colors.primary
                                      : colors.border,
                                  width: 1.5,
                                ),
                              ),
                              child: Text(
                                i < digits.length ? digits[i] : '',
                                style: style,
                              ),
                            ),
                        ],
                      ),
                    );
                  },
                ),
              ),
              Opacity(
                opacity: 0,
                alwaysIncludeSemantics: true,
                child: TextField(
                  key: inputKey,
                  enabled: enabled,
                  controller: controller,
                  autofocus: autofocus,
                  keyboardType: TextInputType.number,
                  autofillHints: const [AutofillHints.oneTimeCode],
                  inputFormatters: [
                    ...?inputFormatters,
                    if (fixedLength case final length?)
                      LengthLimitingTextInputFormatter(length),
                  ],
                  textInputAction: TextInputAction.done,
                  decoration: InputDecoration(
                    labelText: context.l10n.loginCodeLabel,
                  ),
                  onChanged: onChanged,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
