import 'package:explore_egypt/core/theme/app_colors.dart';
import 'package:explore_egypt/features/notifications/presentation/screens/notification_preferences_screen.dart';
import 'package:explore_egypt/features/profile/presentation/screens/profile_screen.dart';
import 'package:explore_egypt/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';

class ProfileSettingsMenuCard extends StatelessWidget {
  const ProfileSettingsMenuCard({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final textTheme = Theme.of(context).textTheme;
    final dividerColor = AppColors.border.withValues(alpha: 0.65);

    return Material(
      color: AppColors.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16.r),
        side: BorderSide(color: AppColors.border),
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        children: [
          InkWell(
            onTap: () {},
            child: Padding(
              padding: EdgeInsetsDirectional.symmetric(
                horizontal: 16.w,
                vertical: 15.h,
              ),
              child: Row(
                children: [
                  Icon(
                    Icons.person_outline_rounded,
                    color: AppColors.primary,
                    size: 18.sp,
                  ),
                  Gap(12.w),
                  Expanded(
                    child: Text(
                      l10n.settingsAccount,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: textTheme.bodyMedium?.copyWith(
                        color: AppColors.textPrimary,
                        fontSize: 13.sp,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                  Gap(8.w),
                  Icon(
                    Icons.chevron_left_rounded,
                    color: AppColors.textSecondary,
                    size: 20.sp,
                  ),
                ],
              ),
            ),
          ),
          Divider(
            height: 1,
            thickness: 1,
            color: dividerColor,
            indent: 16.w,
            endIndent: 16.w,
          ),
          InkWell(
            onTap: () {
              Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => const NotificationPreferencesScreen(),
                ),
              );
            },
            child: Padding(
              padding: EdgeInsetsDirectional.symmetric(
                horizontal: 16.w,
                vertical: 15.h,
              ),
              child: Row(
                children: [
                  Icon(
                    Icons.notifications_none_rounded,
                    color: AppColors.primary,
                    size: 18.sp,
                  ),
                  Gap(12.w),
                  Expanded(
                    child: Text(
                      l10n.settingsNotifications,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: textTheme.bodyMedium?.copyWith(
                        color: AppColors.textPrimary,
                        fontSize: 13.sp,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                  Gap(8.w),
                  Icon(
                    Icons.chevron_left_rounded,
                    color: AppColors.textSecondary,
                    size: 20.sp,
                  ),
                ],
              ),
            ),
          ),
          Divider(
            height: 1,
            thickness: 1,
            color: dividerColor,
            indent: 16.w,
            endIndent: 16.w,
          ),
          InkWell(
            onTap: () {
              Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => const LanguageAppearanceSettingsView(),
                ),
              );
            },
            child: Padding(
              padding: EdgeInsetsDirectional.symmetric(
                horizontal: 16.w,
                vertical: 15.h,
              ),
              child: Row(
                children: [
                  Icon(
                    Icons.translate_rounded,
                    color: AppColors.primary,
                    size: 18.sp,
                  ),
                  Gap(12.w),
                  Expanded(
                    child: Text(
                      l10n.settingsLanguageAppearance,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: textTheme.bodyMedium?.copyWith(
                        color: AppColors.textPrimary,
                        fontSize: 13.sp,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                  Gap(8.w),
                  Icon(
                    Icons.chevron_left_rounded,
                    color: AppColors.textSecondary,
                    size: 20.sp,
                  ),
                ],
              ),
            ),
          ),
          Divider(
            height: 1,
            thickness: 1,
            color: dividerColor,
            indent: 16.w,
            endIndent: 16.w,
          ),
          InkWell(
            onTap: () {},
            child: Padding(
              padding: EdgeInsetsDirectional.symmetric(
                horizontal: 16.w,
                vertical: 15.h,
              ),
              child: Row(
                children: [
                  Icon(
                    Icons.shield_outlined,
                    color: AppColors.primary,
                    size: 18.sp,
                  ),
                  Gap(12.w),
                  Expanded(
                    child: Text(
                      l10n.settingsPrivacy,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: textTheme.bodyMedium?.copyWith(
                        color: AppColors.textPrimary,
                        fontSize: 13.sp,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                  Gap(8.w),
                  Icon(
                    Icons.chevron_left_rounded,
                    color: AppColors.textSecondary,
                    size: 20.sp,
                  ),
                ],
              ),
            ),
          ),
          Divider(
            height: 1,
            thickness: 1,
            color: dividerColor,
            indent: 16.w,
            endIndent: 16.w,
          ),
          InkWell(
            onTap: () {},
            child: Padding(
              padding: EdgeInsetsDirectional.symmetric(
                horizontal: 16.w,
                vertical: 15.h,
              ),
              child: Row(
                children: [
                  Icon(
                    Icons.info_outline_rounded,
                    color: AppColors.primary,
                    size: 18.sp,
                  ),
                  Gap(12.w),
                  Expanded(
                    child: Text(
                      l10n.settingsAboutApp,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: textTheme.bodyMedium?.copyWith(
                        color: AppColors.textPrimary,
                        fontSize: 13.sp,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                  Gap(8.w),
                  Icon(
                    Icons.chevron_left_rounded,
                    color: AppColors.textSecondary,
                    size: 20.sp,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
