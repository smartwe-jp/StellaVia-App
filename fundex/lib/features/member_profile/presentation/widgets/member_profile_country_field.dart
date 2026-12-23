import 'package:core_ui_kit/core_ui_kit.dart';
import 'package:flutter/material.dart';

import '../../../../app/localization/app_localizations_ext.dart';
import '../support/member_profile_countries.dart';

class MemberProfileCountryField extends StatelessWidget {
  const MemberProfileCountryField({
    super.key,
    required this.label,
    required this.controller,
  });

  final String label;
  final TextEditingController controller;

  @override
  Widget build(BuildContext context) {
    final current = controller.text;
    final countries = memberProfileCountries(context.l10n);
    if (current.isNotEmpty) countries.putIfAbsent(current, () => current);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppFieldLabel(
          label: label,
          requiredLabel: context.l10n.corpFormRequired,
        ),
        const SizedBox(height: 8),
        DropdownButtonFormField<String>(
          isExpanded: true,
          icon: Icon(
            Icons.keyboard_arrow_down_rounded,
            color: context.appColors.textSecondary,
          ),
          style: context.appTextTheme.inputText,
          borderRadius: BorderRadius.circular(12),
          initialValue: current.isEmpty ? null : current,
          items: [
            for (final country in countries.entries)
              DropdownMenuItem(
                value: country.key,
                child: Text(
                  country.value,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
          ],
          onChanged: (value) {
            if (value != null) controller.text = value;
          },
        ),
      ],
    );
  }
}
