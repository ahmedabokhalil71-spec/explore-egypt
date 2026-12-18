import 'package:explore_egypt/core/theme/app_colors.dart';
import 'package:explore_egypt/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ExploreSearchBar extends StatelessWidget {
  const ExploreSearchBar({super.key});

  @override
  Widget build(BuildContext context) {
    Theme.of(context);
    final l10n = AppLocalizations.of(context)!;

    return Container(
      height: 48.h,
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(14.r),
        border: Border.all(color: AppColors.border),
      ),
      child: TextField(
        style: TextStyle(color: AppColors.textPrimary, fontSize: 13.sp),
        decoration: InputDecoration(
          hintText: l10n.searchHint,
          hintStyle: TextStyle(color: AppColors.textSecondary, fontSize: 12.sp),
          prefixIcon: Icon(
            Icons.search,
            color: AppColors.textSecondary,
            size: 19.sp,
          ),
          border: InputBorder.none,
          contentPadding: EdgeInsetsDirectional.symmetric(vertical: 13.h),
        ),
      ),
    );
  }
}
