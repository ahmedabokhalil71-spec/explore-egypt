// ignore_for_file: deprecated_member_use

import 'package:explore_egypt/core/theme/app_colors.dart';
import 'package:explore_egypt/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';

class SplashTopBadge extends StatelessWidget {
  const SplashTopBadge({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final textTheme = Theme.of(context).textTheme;

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          width: 46.w,
          height: 1.h,
          color: AppColors.primary.withValues(alpha: 0.55),
        ),
        Gap(12.w),
        Text(
          l10n.splashEgypt,
          style: textTheme.bodySmall?.copyWith(
            color: AppColors.primary,
            fontSize: 10.5.sp,
            fontWeight: FontWeight.w600,
            letterSpacing: 2.4,
          ),
        ),
        Gap(12.w),
        Container(
          width: 46.w,
          height: 1.h,
          color: AppColors.primary.withValues(alpha: 0.55),
        ),
      ],
    );
  }
}
