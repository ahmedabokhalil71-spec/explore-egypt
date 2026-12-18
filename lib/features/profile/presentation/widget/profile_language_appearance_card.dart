import 'package:explore_egypt/core/settings/app_settings_scope.dart';
import 'package:explore_egypt/core/theme/app_colors.dart';
import 'package:explore_egypt/features/profile/presentation/widget/profile_language_picker_dialog.dart';
import 'package:explore_egypt/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ProfileLanguageAppearanceCard extends StatelessWidget {
  const ProfileLanguageAppearanceCard({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final textTheme = Theme.of(context).textTheme;
    final settings = AppSettingsScope.of(context);
    final isLightMode = settings.themeMode == ThemeMode.light;
    final currentLanguage = settings.locale.languageCode == 'ar'
        ? l10n.languageArabic
        : l10n.languageEnglish;

    return Material(
      color: AppColors.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16.r),
        side: BorderSide(color: AppColors.border),
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        children: [
          ListTile(
            contentPadding: EdgeInsetsDirectional.symmetric(
              horizontal: 16.w,
              vertical: 6.h,
            ),
            leading: Icon(
              Icons.translate_rounded,
              color: AppColors.primary,
              size: 20.sp,
            ),
            title: Text(
              l10n.settingsLanguage,
              style: textTheme.bodyMedium?.copyWith(
                color: AppColors.textPrimary,
                fontSize: 14.sp,
                fontWeight: FontWeight.w600,
              ),
            ),
            subtitle: Text(
              currentLanguage,
              style: textTheme.bodySmall?.copyWith(
                color: AppColors.textSecondary,
                fontSize: 12.sp,
              ),
            ),
            trailing: Icon(
              Icons.chevron_left_rounded,
              color: AppColors.textSecondary,
              size: 20.sp,
            ),
            onTap: () {
              showDialog<void>(
                context: context,
                builder: (_) => const ProfileLanguagePickerDialog(),
              );
            },
          ),
          Divider(
            height: 1,
            thickness: 1,
            color: AppColors.border.withValues(alpha: 0.65),
            indent: 16.w,
            endIndent: 16.w,
          ),
          SwitchListTile(
            contentPadding: EdgeInsetsDirectional.symmetric(
              horizontal: 16.w,
              vertical: 6.h,
            ),
            secondary: Icon(
              isLightMode
                  ? Icons.light_mode_outlined
                  : Icons.dark_mode_outlined,
              color: AppColors.primary,
              size: 20.sp,
            ),
            title: Text(
              l10n.settingsAppearance,
              style: textTheme.bodyMedium?.copyWith(
                color: AppColors.textPrimary,
                fontSize: 14.sp,
                fontWeight: FontWeight.w600,
              ),
            ),
            subtitle: Text(
              isLightMode ? l10n.appearanceLight : l10n.appearanceDark,
              style: textTheme.bodySmall?.copyWith(
                color: AppColors.textSecondary,
                fontSize: 12.sp,
              ),
            ),
            activeThumbColor: AppColors.primary,
            value: isLightMode,
            onChanged: (value) {
              settings.onThemeModeChange(
                value ? ThemeMode.light : ThemeMode.dark,
              );
            },
          ),
        ],
      ),
    );
  }
}
