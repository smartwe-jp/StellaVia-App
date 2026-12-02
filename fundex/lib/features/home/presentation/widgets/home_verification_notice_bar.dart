import 'package:core_ui_kit/core_ui_kit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../support/home_design_theme.dart';

class HomeVerificationNoticeBar extends StatelessWidget {
  const HomeVerificationNoticeBar({
    super.key,
    required this.title,
    required this.message,
    required this.onTap,
  });

  final String title, message;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    return Material(
      color: HomeDesignTheme.verificationNotice,
      borderRadius: BorderRadius.circular(12),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Row(
            spacing: 10,
            children: [
              SvgPicture.asset(
                'assets/images/home-unverified-alert.svg',
                width: 20,
                height: 20,
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: 2,
                  children: [
                    Text(
                      title,
                      style: context.appTextTheme.bodyStrong.copyWith(
                        fontSize: 14,
                        height: 20 / 14,
                      ),
                    ),
                    Text(
                      message,
                      style: context.appTextTheme.caption.copyWith(
                        color: colors.textSecondary,
                        fontSize: 12,
                        height: 1.5,
                      ),
                    ),
                  ],
                ),
              ),
              SvgPicture.asset(
                'assets/images/home-unverified-warning-chevron.svg',
                width: 16,
                height: 16,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
