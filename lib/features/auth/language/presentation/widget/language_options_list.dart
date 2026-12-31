// ignore_for_file: deprecated_member_use

import 'package:explore_egypt/core/theme/app_colors.dart';
import 'package:explore_egypt/features/auth/language/presentation/screen/Languageselectionscreen.dart';
import 'package:explore_egypt/features/auth/language/presentation/widget/language_selection_indicator.dart';
import 'package:explore_egypt/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';

class LanguageOptionsList extends StatelessWidget {
  const LanguageOptionsList({super.key});

  Widget _buildOptionCard(
    BuildContext context, {
    required String title,
    required String subtitle,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    final textTheme = Theme.of(context).textTheme;

    return Material(
      color: isSelected
          ? AppColors.surface
          : AppColors.surfaceElevated.withValues(alpha: 0.72),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14.r),
        side: BorderSide(
          color: isSelected ? AppColors.primaryLight : AppColors.border,
          width: isSelected ? 1.4 : 1.0,
        ),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: EdgeInsetsDirectional.symmetric(
            horizontal: 20.w,
            vertical: 18.h,
          ),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: textTheme.titleMedium?.copyWith(
                        color: AppColors.textPrimary,
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    Gap(4.h),
                    Text(
                      subtitle,
                      style: textTheme.bodySmall?.copyWith(
                        color: AppColors.textSecondary,
                        fontSize: 13.sp,
                      ),
                    ),
                  ],
                ),
              ),
              Gap(12.w),
              if (isSelected)
                const LanguageSelectionIndicator()
              else
                Container(
                  width: 22.r,
                  height: 22.r,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: AppColors.textSecondary.withValues(alpha: 0.55),
                      width: 1.5,
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final scope = LanguageSelectionScope.of(context);

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        _buildOptionCard(
          context,
          title: l10n.languageEnglish,
          subtitle: l10n.languageEnglishSubtitle,
          isSelected: scope.selectedLanguage == AppLanguageOption.english,
          onTap: () => scope.onSelectLanguage(AppLanguageOption.english),
        ),
        Gap(14.h),
        _buildOptionCard(
          context,
          title: l10n.languageArabic,
          subtitle: l10n.languageArabicSubtitle,
          isSelected: scope.selectedLanguage == AppLanguageOption.arabic,
          onTap: () => scope.onSelectLanguage(AppLanguageOption.arabic),
        ),
      ],
    );
  }
}
