// ignore_for_file: deprecated_member_use

import 'package:explore_egypt/core/theme/app_colors.dart';
import 'package:explore_egypt/features/auth/onboarding/presentation/screen/onboarding_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class OnboardingPageIndicator extends StatelessWidget {
  const OnboardingPageIndicator({super.key});

  @override
  Widget build(BuildContext context) {
    Theme.of(context);
    final scope = OnboardingScope.of(context);

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(
        scope.totalPages,
        (index) => AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          margin: EdgeInsetsDirectional.symmetric(horizontal: 4.w),
          height: 6.h,
          width: scope.currentPage == index ? 24.w : 8.w,
          decoration: BoxDecoration(
            color: scope.currentPage == index
                ? AppColors.primaryLight
                : AppColors.surfaceElevated,
            borderRadius: BorderRadius.circular(4.r),
          ),
        ),
      ),
    );
  }
}
