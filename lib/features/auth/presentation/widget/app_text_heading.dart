// ignore_for_file: deprecated_member_use

import 'package:explore_egypt/core/theme/app_colors.dart';
import 'package:explore_egypt/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AppTextHeading extends StatelessWidget {
  const AppTextHeading({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final textTheme = Theme.of(context).textTheme;

    return Text(
      l10n.welcomeBack,
      style: textTheme.titleLarge?.copyWith(
        color: AppColors.textPrimary,
        fontSize: 28.sp,
        fontWeight: FontWeight.bold,
        fontFamily: 'Serif',
      ),
    );
  }
}
