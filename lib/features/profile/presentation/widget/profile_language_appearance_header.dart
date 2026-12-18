import 'package:explore_egypt/core/theme/app_colors.dart';
import 'package:explore_egypt/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';

class ProfileLanguageAppearanceHeader extends StatelessWidget {
  const ProfileLanguageAppearanceHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final textTheme = Theme.of(context).textTheme;

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: Text(
            l10n.settingsLanguageAppearance,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: textTheme.headlineSmall?.copyWith(
              color: AppColors.textPrimary,
              fontSize: 20.sp,
              fontWeight: FontWeight.bold,
              fontFamily: 'Serif',
            ),
          ),
        ),
        Gap(12.w),
        IconButton(
          tooltip: l10n.backButton,
          onPressed: () => Navigator.of(context).maybePop(),
          padding: EdgeInsets.zero,
          constraints: BoxConstraints.tightFor(width: 36.r, height: 36.r),
          icon: Icon(
            Icons.arrow_forward,
            color: AppColors.textPrimary,
            size: 18.sp,
          ),
          style: IconButton.styleFrom(
            backgroundColor: AppColors.surfaceElevated,
            shape: CircleBorder(side: BorderSide(color: AppColors.border)),
          ),
        ),
      ],
    );
  }
}
