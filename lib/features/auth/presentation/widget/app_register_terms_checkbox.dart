// ignore_for_file: deprecated_member_use

import 'package:explore_egypt/core/theme/app_colors.dart';
import 'package:explore_egypt/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';

class AppRegisterTermsCheckbox extends StatefulWidget {
  const AppRegisterTermsCheckbox({super.key});

  @override
  State<AppRegisterTermsCheckbox> createState() =>
      _AppRegisterTermsCheckboxState();
}

class _AppRegisterTermsCheckboxState extends State<AppRegisterTermsCheckbox> {
  bool _agreeTerms = false;

  void _toggleTerms() {
    setState(() {
      _agreeTerms = !_agreeTerms;
    });
  }

  @override
  Widget build(BuildContext context) {
    Theme.of(context);
    final l10n = AppLocalizations.of(context)!;

    return InkWell(
      onTap: _toggleTerms,
      borderRadius: BorderRadius.circular(8.r),
      child: Row(
        children: [
          Container(
            width: 20.w,
            height: 20.h,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: _agreeTerms ? AppColors.primary : Colors.transparent,
              border: Border.all(
                color: _agreeTerms
                    ? AppColors.primary
                    : AppColors.textSecondary,
                width: 1.5.w,
              ),
            ),
            child: _agreeTerms
                ? Icon(Icons.check, size: 13.sp, color: AppColors.textPrimary)
                : null,
          ),
          Gap(10.w),
          Expanded(
            child: Text(
              l10n.agreeTerms,
              style: TextStyle(color: AppColors.textSecondary, fontSize: 13.sp),
            ),
          ),
        ],
      ),
    );
  }
}
