// ignore_for_file: deprecated_member_use

import 'package:explore_egypt/core/theme/app_colors.dart';
import 'package:explore_egypt/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';

class ForgotPasswordHeader extends StatelessWidget {
  const ForgotPasswordHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final textTheme = Theme.of(context).textTheme;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 72.r,
          height: 72.r,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: AppColors.primaryLight.withValues(alpha: 0.10),
            border: Border.all(
              color: AppColors.primaryLight.withValues(alpha: 0.45),
              width: 1.2.w,
            ),
          ),
          child: Icon(
            Icons.history,
            color: AppColors.primaryLight,
            size: 32.sp,
          ),
        ),
        Gap(24.h),
        Text(
          l10n.forgotPasswordTitle,
          textAlign: TextAlign.center,
          style: textTheme.headlineMedium?.copyWith(
            color: AppColors.textPrimary,
            fontSize: 28.sp,
            fontWeight: FontWeight.bold,
            fontFamily: 'Serif',
          ),
        ),
        Gap(12.h),
        Text(
          l10n.forgotPasswordSubtitle,
          textAlign: TextAlign.center,
          style: textTheme.bodyMedium?.copyWith(
            color: AppColors.textSecondary,
            fontSize: 14.sp,
            height: 1.5,
          ),
        ),
      ],
    );
  }
}
