// ignore_for_file: deprecated_member_use

import 'package:explore_egypt/core/constants/app_images.dart';
import 'package:explore_egypt/core/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ExploreEgyptHeaderImage extends StatelessWidget {
  const ExploreEgyptHeaderImage({super.key});

  @override
  Widget build(BuildContext context) {
    Theme.of(context);
    return SizedBox(
      width: double.infinity,
      height: MediaQuery.of(context).size.height * 0.36,
      child: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset(
            AppImages.nile,
            fit: BoxFit.cover,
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
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  AppColors.background,
                  AppColors.background.withValues(alpha: 0.15),
                  Colors.transparent,
                  AppColors.background.withValues(alpha: 0.25),
                  AppColors.background,
                ],
                stops: const [0.0, 0.18, 0.5, 0.82, 1.0],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
