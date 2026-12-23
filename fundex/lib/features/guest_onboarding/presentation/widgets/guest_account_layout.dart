import 'package:core_ui_kit/core_ui_kit.dart';
import 'package:flutter/material.dart';

/// Shared vertical rhythm of the three guest account screens.
class GuestAccountLayout extends StatelessWidget {
  const GuestAccountLayout({
    super.key,
    required this.appBar,
    required this.children,
  });
  final PreferredSizeWidget appBar;
  final List<Widget> children;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.appColors.surface,
      appBar: appBar,
      body: SafeArea(
        top: false,
        child: CustomScrollView(
          keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
          slivers: [
            SliverFillRemaining(
              hasScrollBody: false,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 24, 20, 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: children,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
