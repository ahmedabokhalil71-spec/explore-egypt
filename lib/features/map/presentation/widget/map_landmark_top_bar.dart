// ignore_for_file: deprecated_member_use

import 'package:explore_egypt/core/theme/app_colors.dart';
import 'package:explore_egypt/features/map/presentation/screens/map_landmark_preview_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class MapLandmarkTopBar extends StatelessWidget {
  const MapLandmarkTopBar({super.key});

  @override
  Widget build(BuildContext context) {
    Theme.of(context);
    final scope = MapLandmarkScope.of(context);

    return SafeArea(
      bottom: false,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          GestureDetector(
            onTap: () => Navigator.of(context).pop(),
            child: Container(
              width: 40.r,
              height: 40.r,
              decoration: BoxDecoration(
                color: AppColors.surface.withValues(alpha: 0.95),
                shape: BoxShape.circle,
                border: Border.all(color: AppColors.border),
              ),
              child: Icon(
                Icons.arrow_back,
                color: AppColors.textPrimary,
                size: 20.sp,
              ),
            ),
          ),
          GestureDetector(
            onTap: scope.onLocate,
            child: Container(
              width: 40.r,
              height: 40.r,
              decoration: BoxDecoration(
                color: AppColors.surface.withValues(alpha: 0.95),
                shape: BoxShape.circle,
                border: Border.all(color: AppColors.border),
              ),
              child: Icon(
                Icons.gps_fixed,
                color: AppColors.primary,
                size: 20.sp,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
