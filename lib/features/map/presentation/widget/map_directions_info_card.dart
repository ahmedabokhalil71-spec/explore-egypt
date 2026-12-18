// ignore_for_file: deprecated_member_use

import 'package:explore_egypt/core/theme/app_colors.dart';
import 'package:explore_egypt/features/map/presentation/screens/map_directions_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';

class MapDirectionsInfoCard extends StatelessWidget {
  const MapDirectionsInfoCard({super.key});

  @override
  Widget build(BuildContext context) {
    final scope = MapDirectionsScope.of(context);
    final textTheme = Theme.of(context).textTheme;

    return Container(
      padding: EdgeInsetsDirectional.all(16.r),
      decoration: BoxDecoration(
        color: AppColors.surface.withValues(alpha: 0.97),
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '${scope.duration} (${scope.distance})',
                      style: textTheme.titleMedium?.copyWith(
                        color: AppColors.primary,
                        fontSize: 16.sp,
                        fontWeight: FontWeight.bold,
                        fontFamily: 'Serif',
                      ),
                    ),
                    Gap(3.h),
                    Text(
                      'Ø¹Ø¨Ø± Ø·Ø±ÙŠÙ‚ Ø§Ù„Ù†ÙŠÙ„ â€¢ Ø­Ø±ÙƒØ© Ù…Ø±ÙˆØ± Ø®ÙÙŠÙØ©',
                      style: TextStyle(
                        color: AppColors.textSecondary,
                        fontSize: 11.5.sp,
                      ),
                    ),
                  ],
                ),
              ),
              Gap(8.w),
              Container(
                padding: EdgeInsetsDirectional.symmetric(
                  horizontal: 10.w,
                  vertical: 5.h,
                ),
                decoration: BoxDecoration(
                  color: AppColors.surfaceElevated,
                  borderRadius: BorderRadius.circular(10.r),
                  border: Border.all(color: AppColors.border),
                ),
                child: Text(
                  'Ø£Ø³Ø±Ø¹ Ù…Ø³Ø§Ø±',
                  style: TextStyle(
                    color: AppColors.primary,
                    fontSize: 11.sp,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
          Gap(14.h),
          ElevatedButton.icon(
            onPressed: scope.onToggleNavigation,
            icon: Icon(
              scope.isNavigating ? Icons.stop : Icons.navigation,
              color: AppColors.black,
              size: 18.sp,
            ),
            label: Text(
              scope.isNavigating ? 'Ø¥ÙŠÙ‚Ø§Ù Ø§Ù„Ù…Ù„Ø§Ø­Ø©' : 'Ø¨Ø¯Ø¡ Ø§Ù„Ù…Ù„Ø§Ø­Ø©',
              style: TextStyle(
                color: AppColors.black,
                fontSize: 14.sp,
                fontWeight: FontWeight.w700,
              ),
            ),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primary,
              padding: EdgeInsetsDirectional.symmetric(vertical: 13.h),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12.r),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
