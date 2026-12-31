// ignore_for_file: deprecated_member_use

import 'package:explore_egypt/core/constants/app_images.dart';
import 'package:explore_egypt/core/theme/app_colors.dart';
import 'package:explore_egypt/features/auth/onboarding/presentation/screen/onboarding_screen.dart';
import 'package:explore_egypt/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';

class OnboardingPageView extends StatelessWidget {
  const OnboardingPageView({super.key});

  Widget _buildPage(
    BuildContext context, {
    required String imagePath,
    required String title,
    required String description,
  }) {
    final textTheme = Theme.of(context).textTheme;

    return Column(
      children: [
        Expanded(
          flex: 6,
          child: Container(
            width: double.infinity,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16.r),
              color: AppColors.surface,
              border: Border.all(color: AppColors.border),
            ),
            clipBehavior: Clip.antiAlias,
            child: Image.asset(
              imagePath,
              fit: BoxFit.cover,
              width: double.infinity,
              errorBuilder: (_, _, _) => Container(
                color: AppColors.surfaceElevated,
                alignment: Alignment.center,
                child: Icon(
                  Icons.image_not_supported_outlined,
                  color: AppColors.primary,
                  size: 26.sp,
                ),
              ),
            ),
          ),
        ),
        Gap(36.h),
        Text(
          title,
          textAlign: TextAlign.center,
          style: textTheme.headlineMedium?.copyWith(
            color: AppColors.textPrimary,
            fontSize: 28.sp,
            fontWeight: FontWeight.bold,
            fontFamily: 'Serif',
            height: 1.25,
          ),
        ),
        Gap(16.h),
        Padding(
          padding: EdgeInsetsDirectional.symmetric(horizontal: 8.w),
          child: Text(
            description,
            textAlign: TextAlign.center,
            style: textTheme.bodyMedium?.copyWith(
              color: AppColors.textSecondary,
              fontSize: 14.sp,
              height: 1.5,
            ),
          ),
        ),
        Gap(24.h),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final scope = OnboardingScope.of(context);
    final l10n = AppLocalizations.of(context)!;

    return PageView(
      controller: scope.pageController,
      onPageChanged: scope.onPageChanged,
      children: [
        _buildPage(
          context,
          imagePath: AppImages.pyramids,
          title: l10n.page1_title,
          description: l10n.page1_description,
        ),
        _buildPage(
          context,
          imagePath: AppImages.karnak,
          title: l10n.page2_title,
          description: l10n.page2_description,
        ),
      ],
    );
  }
}
