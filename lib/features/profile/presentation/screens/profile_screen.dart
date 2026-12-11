import 'package:explore_egypt/core/settings/app_settings_scope.dart';
import 'package:explore_egypt/core/theme/app_colors.dart';
import 'package:explore_egypt/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

enum SettingsSectionType {
  profile,
  accountSettings,
  notifications,
  languageAndAppearance,
  privacy,
  aboutExploreEgypt,
}

class SettingsMenuItem {
  final SettingsSectionType type;
  final String Function(AppLocalizations l10n) titleBuilder;
  final IconData icon;

  const SettingsMenuItem({
    required this.type,
    required this.titleBuilder,
    required this.icon,
  });
}

class SettingsView extends StatelessWidget {
  final String userName;
  final String userEmail;
  final String initials;
  final VoidCallback? onBack;
  final ValueChanged<SettingsSectionType>? onItemTap;
  final VoidCallback? onLogout;

  const SettingsView({
    super.key,
    this.userName = 'أميرة حسن',
    this.userEmail = 'amira.hassan@example.com',
    this.initials = 'أح',
    this.onBack,
    this.onItemTap,
    this.onLogout,
  });

  List<SettingsMenuItem> _menuItems(AppLocalizations l10n) => [
    SettingsMenuItem(
      type: SettingsSectionType.accountSettings,
      titleBuilder: (l) => l.settingsAccount,
      icon: Icons.person_outline_rounded,
    ),
    SettingsMenuItem(
      type: SettingsSectionType.notifications,
      titleBuilder: (l) => l.settingsNotifications,
      icon: Icons.notifications_none_rounded,
    ),
    SettingsMenuItem(
      type: SettingsSectionType.languageAndAppearance,
      titleBuilder: (l) => l.settingsLanguageAppearance,
      icon: Icons.translate_rounded,
    ),
    SettingsMenuItem(
      type: SettingsSectionType.privacy,
      titleBuilder: (l) => l.settingsPrivacy,
      icon: Icons.shield_outlined,
    ),
    SettingsMenuItem(
      type: SettingsSectionType.aboutExploreEgypt,
      titleBuilder: (l) => l.settingsAboutApp,
      icon: Icons.info_outline_rounded,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    if (l10n == null) return const SizedBox.shrink();

    final textTheme = Theme.of(context).textTheme;
    final items = _menuItems(l10n);

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 16.h),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    l10n.settingsTitle,
                    style: textTheme.headlineSmall?.copyWith(
                      color: AppColors.textPrimary,
                      fontSize: 24.sp,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  GestureDetector(
                    onTap: onBack ?? () => Navigator.of(context).maybePop(),
                    child: Container(
                      width: 36.r,
                      height: 36.r,
                      decoration: BoxDecoration(
                        color: AppColors.surfaceElevated,
                        shape: BoxShape.circle,
                        border: Border.all(color: AppColors.border),
                      ),
                      child: Icon(
                        Icons.arrow_forward,
                        color: AppColors.textPrimary,
                        size: 18.sp,
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 20.h),
              _ProfileSummaryCard(
                name: userName,
                email: userEmail,
                initials: initials,
                onTap: () => onItemTap?.call(SettingsSectionType.profile),
              ),
              SizedBox(height: 16.h),
              Container(
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  borderRadius: BorderRadius.circular(18.r),
                  border: Border.all(color: AppColors.border),
                ),
                clipBehavior: Clip.antiAlias,
                child: Column(
                  children: List.generate(items.length, (index) {
                    final item = items[index];
                    final isLast = index == items.length - 1;
                    return Column(
                      children: [
                        _SettingsRowTile(
                          icon: item.icon,
                          title: item.titleBuilder(l10n),
                          onTap: () => onItemTap?.call(item.type),
                        ),
                        if (!isLast)
                          Divider(
                            height: 1,
                            thickness: 1,
                            color: AppColors.border.withValues(alpha: 0.65),
                            indent: 16.w,
                            endIndent: 16.w,
                          ),
                      ],
                    );
                  }),
                ),
              ),
              const Spacer(),
              _LogoutButton(label: l10n.logoutButton, onTap: onLogout ?? () {}),
              SizedBox(height: 20.h),
            ],
          ),
        ),
      ),
    );
  }
}

class LanguageAppearanceSettingsView extends StatelessWidget {
  const LanguageAppearanceSettingsView({super.key});

  Future<void> _selectLocale(
    BuildContext dialogContext,
    AppSettingsScope settings,
    Locale locale,
  ) async {
    await settings.onLocaleChange(locale);
    if (dialogContext.mounted) Navigator.of(dialogContext).pop();
  }

  void _showLanguagePicker(
    BuildContext context,
    AppLocalizations l10n,
    AppSettingsScope settings,
  ) {
    showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(l10n.languageScreenTitle),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _languageOption(
              dialogContext,
              l10n.languageArabic,
              const Locale('ar'),
              settings,
            ),
            _languageOption(
              dialogContext,
              l10n.languageEnglish,
              const Locale('en'),
              settings,
            ),
          ],
        ),
      ),
    );
  }

  Widget _languageOption(
    BuildContext dialogContext,
    String label,
    Locale locale,
    AppSettingsScope settings,
  ) {
    final selected = settings.locale.languageCode == locale.languageCode;
    return ListTile(
      contentPadding: EdgeInsets.zero,
      title: Text(label),
      trailing: Icon(
        selected ? Icons.radio_button_checked : Icons.radio_button_unchecked,
        color: selected ? AppColors.primary : AppColors.textSecondary,
      ),
      onTap: () => _selectLocale(dialogContext, settings, locale),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    if (l10n == null) return const SizedBox.shrink();

    final settings = AppSettingsScope.of(context);
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 16.h),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    l10n.settingsLanguageAppearance,
                    style: theme.textTheme.headlineSmall?.copyWith(
                      fontSize: 22.sp,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  IconButton(
                    tooltip: l10n.backButton,
                    onPressed: () => Navigator.of(context).maybePop(),
                    icon: const Icon(Icons.arrow_forward),
                  ),
                ],
              ),
              SizedBox(height: 20.h),
              Material(
                color: theme.colorScheme.surface,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(18.r),
                  side: BorderSide(color: theme.dividerColor),
                ),
                clipBehavior: Clip.antiAlias,
                child: Column(
                  children: [
                    ListTile(
                      leading: Icon(
                        Icons.language_rounded,
                        color: theme.colorScheme.primary,
                      ),
                      title: Text(l10n.settingsLanguage),
                      subtitle: Text(
                        settings.locale.languageCode == 'ar'
                            ? l10n.languageArabic
                            : l10n.languageEnglish,
                      ),
                      trailing: Icon(
                        Icons.chevron_left_rounded,
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                      onTap: () => _showLanguagePicker(context, l10n, settings),
                    ),
                    Divider(
                      height: 1,
                      indent: 16.w,
                      endIndent: 16.w,
                      color: theme.dividerColor,
                    ),
                    SwitchListTile(
                      secondary: Icon(
                        Icons.palette_outlined,
                        color: theme.colorScheme.primary,
                      ),
                      title: Text(l10n.settingsAppearance),
                      subtitle: Text(
                        settings.themeMode == ThemeMode.dark
                            ? l10n.appearanceDark
                            : l10n.appearanceLight,
                      ),
                      value: settings.themeMode == ThemeMode.dark,
                      onChanged: (isDark) => settings.onThemeModeChange(
                        isDark ? ThemeMode.dark : ThemeMode.light,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ProfileSummaryCard extends StatelessWidget {
  final String name;
  final String email;
  final String initials;
  final VoidCallback onTap;

  const _ProfileSummaryCard({
    required this.name,
    required this.email,
    required this.initials,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 14.h),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(18.r),
          border: Border.all(
            color: AppColors.primary.withValues(alpha: 0.7),
            width: 1.2,
          ),
        ),
        child: Row(
          children: [
            Icon(
              Icons.chevron_left_rounded,
              color: AppColors.textSecondary,
              size: 20.sp,
            ),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: AppColors.textPrimary,
                      fontSize: 15.sp,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 3.h),
                  Text(
                    email,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: AppColors.textSecondary,
                      fontSize: 11.sp,
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(width: 12.w),
            Container(
              width: 44.r,
              height: 44.r,
              decoration: const BoxDecoration(
                color: AppColors.primary,
                shape: BoxShape.circle,
              ),
              alignment: Alignment.center,
              child: Text(
                initials,
                style: TextStyle(
                  color: AppColors.background,
                  fontSize: 14.sp,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SettingsRowTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final VoidCallback onTap;

  const _SettingsRowTile({
    required this.icon,
    required this.title,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 15.h),
        child: Row(
          children: [
            Icon(
              Icons.chevron_left_rounded,
              color: AppColors.textSecondary,
              size: 20.sp,
            ),
            Expanded(
              child: Text(
                title,
                textAlign: TextAlign.end,
                style: TextStyle(
                  color: AppColors.textPrimary,
                  fontSize: 13.sp,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            SizedBox(width: 12.w),
            Icon(icon, color: AppColors.primary, size: 18.sp),
          ],
        ),
      ),
    );
  }
}

class _LogoutButton extends StatelessWidget {
  final String label;
  final VoidCallback onTap;

  const _LogoutButton({required this.label, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.symmetric(vertical: 14.h),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(16.r),
          border: Border.all(color: AppColors.primary.withValues(alpha: 0.45)),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              label,
              style: TextStyle(
                color: AppColors.primaryLight,
                fontSize: 13.sp,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(width: 8.w),
            Icon(Icons.logout_rounded, color: AppColors.primary, size: 17.sp),
          ],
        ),
      ),
    );
  }
}
