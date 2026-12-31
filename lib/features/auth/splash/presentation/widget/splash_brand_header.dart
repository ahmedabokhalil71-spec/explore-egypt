// ignore_for_file: deprecated_member_use

import 'package:explore_egypt/core/theme/app_colors.dart';
import 'package:explore_egypt/features/auth/welcome/presentation/widget/explore_egypt_logo.dart';
import 'package:explore_egypt/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';

class SplashBrandHeader extends StatelessWidget {
  const SplashBrandHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final textTheme = Theme.of(context).textTheme;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        CustomPaint(
          size: Size(38.w, 28.h),
          painter: PyramidLogoPainter(color: AppColors.primary),
        ),
        Gap(10.h),
        Text(
          l10n.splashAppName,
          textAlign: TextAlign.center,
          style: textTheme.titleLarge?.copyWith(
            color: AppColors.textPrimary,
            fontSize: 28.sp,
            fontWeight: FontWeight.bold,
            fontFamily: 'Serif',
            letterSpacing: 0.3,
          ),
        ),
        Gap(4.h),
        Text(
          l10n.splashTagline,
          textAlign: TextAlign.center,
          style: textTheme.bodySmall?.copyWith(
            color: AppColors.primary,
            fontSize: 9.5.sp,
            fontWeight: FontWeight.w600,
            letterSpacing: 2.0,
          ),
        ),
      ],
    );
  }
}
