// ignore_for_file: deprecated_member_use

import 'package:explore_egypt/core/theme/app_colors.dart';
import 'package:explore_egypt/features/details/presentation/screens/destination_details_screen.dart';
import 'package:explore_egypt/features/map/presentation/screens/map_directions_screen.dart';
import 'package:explore_egypt/features/map/presentation/screens/map_landmark_preview_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';

class MapLandmarkPreviewCard extends StatelessWidget {
  const MapLandmarkPreviewCard({super.key});

  @override
  Widget build(BuildContext context) {
    final scope = MapLandmarkScope.of(context);
    final textTheme = Theme.of(context).textTheme;

    return Container(
      padding: EdgeInsetsDirectional.all(14.r),
      decoration: BoxDecoration(
        color: AppColors.surface.withValues(alpha: 0.97),
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(14.r),
            child: SizedBox(
              height: 140.h,
              width: double.infinity,
              child: Image.asset(
                scope.imagePath,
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
            ),
          ),
          Gap(12.h),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                scope.category,
                style: TextStyle(
                  color: AppColors.primary,
                  fontSize: 11.5.sp,
                  fontWeight: FontWeight.w600,
                ),
              ),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.star_rounded,
                    color: AppColors.primary,
                    size: 14.sp,
                  ),
                  Gap(4.w),
                  Text(
                    '${scope.rating}',
                    style: TextStyle(
                      color: AppColors.textPrimary,
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
            ],
          ),
          Gap(4.h),
          Text(
            scope.title,
            style: textTheme.titleMedium?.copyWith(
              color: AppColors.textPrimary,
              fontSize: 17.sp,
              fontWeight: FontWeight.bold,
              fontFamily: 'Serif',
            ),
          ),
          Gap(4.h),
          Text(
            scope.description,
            style: TextStyle(color: AppColors.textSecondary, fontSize: 12.sp),
          ),
          Gap(14.h),
          Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: () {
                    Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (_) => DestinationDetailsScreen(),
                      ),
                    );
                  },
                  style: OutlinedButton.styleFrom(
                    side: BorderSide(color: AppColors.border),
                    padding: EdgeInsetsDirectional.symmetric(vertical: 12.h),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12.r),
                    ),
                  ),
                  child: Text(
                    'Ø¹Ø±Ø¶ Ø§Ù„ØªÙØ§ØµÙŠÙ„',
                    style: TextStyle(
                      color: AppColors.textPrimary,
                      fontSize: 13.sp,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
              Gap(10.w),
              Expanded(
                child: ElevatedButton.icon(
                  onPressed: () {
                    Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (_) => MapDirectionsScreen(
                          destinationTitle: scope.title,
                          destinationLatLng: scope.coordinates,
                        ),
                      ),
                    );
                  },
                  icon: Icon(
                    Icons.directions,
                    color: AppColors.black,
                    size: 18.sp,
                  ),
                  label: Text(
                    'Ø§Ù„Ø§ØªØ¬Ø§Ù‡Ø§Øª',
                    style: TextStyle(
                      color: AppColors.black,
                      fontSize: 13.sp,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    padding: EdgeInsetsDirectional.symmetric(vertical: 12.h),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12.r),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
