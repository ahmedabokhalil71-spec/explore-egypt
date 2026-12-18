// ignore_for_file: deprecated_member_use

import 'package:explore_egypt/core/theme/app_colors.dart';
import 'package:explore_egypt/features/map/presentation/screens/map_directions_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';

class MapDirectionsTopBar extends StatelessWidget {
  const MapDirectionsTopBar({super.key});

  @override
  Widget build(BuildContext context) {
    Theme.of(context);
    final scope = MapDirectionsScope.of(context);

    return SafeArea(
      bottom: false,
      child: Row(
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
          Gap(10.w),
          Expanded(
            child: Container(
              padding: EdgeInsetsDirectional.symmetric(
                horizontal: 14.w,
                vertical: 10.h,
              ),
              decoration: BoxDecoration(
                color: AppColors.surface.withValues(alpha: 0.95),
                borderRadius: BorderRadius.circular(14.r),
                border: Border.all(color: AppColors.border),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
                    children: [
                      Icon(
                        Icons.my_location,
                        color: AppColors.primary,
                        size: 14.sp,
                      ),
                      Gap(8.w),
                      Text(
                        'Ã™â€¦Ã™Ë†Ã™â€šÃ˜Â¹Ã™Å  Ã¢â‚¬Â¢ Ã™Æ’Ã™Ë†Ã˜Â±Ã™â€ Ã™Å Ã˜Â´ Ã˜Â§Ã™â€žÃ™â€ Ã™Å Ã™â€ž',
                        style: TextStyle(
                          color: AppColors.textSecondary,
                          fontSize: 12.sp,
                        ),
                      ),
                    ],
                  ),
                  Divider(color: AppColors.border, height: 12.h),
                  Row(
                    children: [
                      Icon(
                        Icons.location_on,
                        color: AppColors.primary,
                        size: 14.sp,
                      ),
                      Gap(8.w),
                      Expanded(
                        child: Text(
                          scope.destinationName,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            color: AppColors.textPrimary,
                            fontSize: 12.5.sp,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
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
