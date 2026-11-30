import 'package:core_ui_kit/core_ui_kit.dart';
import 'package:flutter/material.dart';

class SimulationNoteHeading extends StatelessWidget {
  const SimulationNoteHeading({
    super.key,
    required this.heading,
    required this.title,
    required this.note,
    this.iconColor,
  });

  final Widget heading;
  final String title;
  final String note;
  final Color? iconColor;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(child: heading),
        IconButton(
          tooltip: title,
          icon: Icon(Icons.info_outline, size: 20, color: iconColor),
          onPressed: () => AppBottomSheet.showAdaptive<void>(
            context: context,
            builder: (sheetContext) => SafeArea(
              top: false,
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Semantics(
                      header: true,
                      child: Text(
                        title,
                        style: sheetContext.appTextTheme.sectionTitle,
                      ),
                    ),
                    const SizedBox(height: UiTokens.spacing12),
                    Text(note, style: sheetContext.appTextTheme.body),
                  ],
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
