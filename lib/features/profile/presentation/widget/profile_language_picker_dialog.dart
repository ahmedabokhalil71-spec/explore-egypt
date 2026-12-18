import 'package:explore_egypt/core/settings/app_settings_scope.dart';
import 'package:explore_egypt/core/theme/app_colors.dart';
import 'package:explore_egypt/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ProfileLanguagePickerDialog extends StatelessWidget {
  const ProfileLanguagePickerDialog({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final textTheme = Theme.of(context).textTheme;
    final settings = AppSettingsScope.of(context);
    final isArabic = settings.locale.languageCode == 'ar';

    return AlertDialog(
      backgroundColor: AppColors.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16.r),
        side: BorderSide(color: AppColors.border),
      ),
      title: Text(
        l10n.settingsLanguage,
        style: textTheme.titleMedium?.copyWith(
          color: AppColors.textPrimary,
          fontSize: 16.sp,
          fontWeight: FontWeight.bold,
          fontFamily: 'Serif',
        ),
      ),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          ListTile(
            contentPadding: EdgeInsets.zero,
            title: Text(
              l10n.languageArabic,
              style: textTheme.bodyMedium?.copyWith(
                color: AppColors.textPrimary,
                fontSize: 14.sp,
              ),
            ),
            trailing: isArabic
                ? Icon(Icons.check_rounded, color: AppColors.primary, size: 20.sp)
                : null,
            onTap: () async {
              await settings.onLocaleChange(const Locale('ar'));
              if (context.mounted) Navigator.of(context).pop();
            },
          ),
          Divider(height: 1, color: AppColors.border),
          ListTile(
            contentPadding: EdgeInsets.zero,
            title: Text(
              l10n.languageEnglish,
              style: textTheme.bodyMedium?.copyWith(
                color: AppColors.textPrimary,
                fontSize: 14.sp,
              ),
            ),
            trailing: !isArabic
                ? Icon(Icons.check_rounded, color: AppColors.primary, size: 20.sp)
                : null,
            onTap: () async {
              await settings.onLocaleChange(const Locale('en'));
              if (context.mounted) Navigator.of(context).pop();
            },
          ),
        ],
      ),
    );
  }
}
