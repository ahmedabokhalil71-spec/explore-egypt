// ignore_for_file: deprecated_member_use

import 'package:explore_egypt/core/theme/app_colors.dart';
import 'package:explore_egypt/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AppRegisterHeading extends StatelessWidget {
  const AppRegisterHeading({super.key});

  @override
  Widget build(BuildContext context) {
    Theme.of(context);
    final l10n = AppLocalizations.of(context)!;

    return Text(
      l10n.registerTitle,
      style: TextStyle(
        color: AppColors.textPrimary,
        fontSize: 30.sp,
        fontWeight: FontWeight.bold,
        fontFamily: 'Serif',
      ),
    );
  }
}
