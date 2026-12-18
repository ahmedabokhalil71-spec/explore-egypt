import 'package:explore_egypt/core/theme/app_colors.dart';
import 'package:explore_egypt/features/profile/presentation/widget/profile_header.dart';
import 'package:explore_egypt/features/profile/presentation/widget/profile_language_appearance_card.dart';
import 'package:explore_egypt/features/profile/presentation/widget/profile_language_appearance_header.dart';
import 'package:explore_egypt/features/profile/presentation/widget/profile_logout_button.dart';
import 'package:explore_egypt/features/profile/presentation/widget/profile_settings_menu_card.dart';
import 'package:explore_egypt/features/profile/presentation/widget/profile_summary_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';

class SettingsView extends StatelessWidget {
  const SettingsView({super.key});

  @override
  Widget build(BuildContext context) {
    Theme.of(context);

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsetsDirectional.symmetric(horizontal: 20.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Gap(16.h),
              const ProfileHeader(),
              Gap(20.h),
              const ProfileSummaryCard(),
              Gap(16.h),
              const ProfileSettingsMenuCard(),
              const Spacer(),
              const ProfileLogoutButton(),
              Gap(20.h),
            ],
          ),
        ),
      ),
    );
  }
}

class LanguageAppearanceSettingsView extends StatelessWidget {
  const LanguageAppearanceSettingsView({super.key});

  @override
  Widget build(BuildContext context) {
    Theme.of(context);

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsetsDirectional.symmetric(horizontal: 20.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Gap(16.h),
              const ProfileLanguageAppearanceHeader(),
              Gap(20.h),
              const ProfileLanguageAppearanceCard(),
            ],
          ),
        ),
      ),
    );
  }
}
