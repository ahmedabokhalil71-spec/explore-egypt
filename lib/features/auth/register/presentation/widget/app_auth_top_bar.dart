// ignore_for_file: deprecated_member_use

import 'package:explore_egypt/core/theme/app_colors.dart';
import 'package:explore_egypt/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';

class AppAuthTopBar extends StatelessWidget {
  const AppAuthTopBar({super.key});

  @override
  Widget build(BuildContext context) {
    Theme.of(context);
    final l10n = AppLocalizations.of(context)!;
    return Row(
      children: [
        InkWell(
          onTap: () => Navigator.maybePop(context),
          borderRadius: BorderRadius.circular(20.r),
          child: Padding(
            padding: EdgeInsets.all(6.r),
            child: Icon(
              Icons.arrow_back,
              color: AppColors.textPrimary,
              size: 20.sp,
            ),
          ),
        ),
        Expanded(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.change_history,
                color: AppColors.primaryLight,
                size: 16.sp,
              ),
              Gap(6.w),
              Text(
                l10n.exploreEgypt,
                style: TextStyle(
                  color: AppColors.primaryLight,
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 1.5,
                ),
              ),
            ],
          ),
        ),
        Gap(32.w),
      ],
    );
  }
}
