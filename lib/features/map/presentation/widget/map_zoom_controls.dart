// ignore_for_file: deprecated_member_use

import 'package:explore_egypt/core/theme/app_colors.dart';
import 'package:explore_egypt/features/map/presentation/widget/map_canvas_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';

class MapZoomControls extends StatelessWidget {
  const MapZoomControls({super.key});

  @override
  Widget build(BuildContext context) {
    Theme.of(context);

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          decoration: BoxDecoration(
            color: AppColors.surface.withValues(alpha: 0.95),
            borderRadius: BorderRadius.circular(14.r),
            border: Border.all(color: AppColors.border),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              InkWell(
                onTap: MapCanvasView.zoomIn,
                borderRadius: BorderRadius.circular(12.r),
                child: SizedBox(
                  width: 38.r,
                  height: 38.r,
                  child: Icon(
                    Icons.add,
                    color: AppColors.textPrimary,
                    size: 20.sp,
                  ),
                ),
              ),
              Divider(height: 1, thickness: 1, color: AppColors.border),
              InkWell(
                onTap: MapCanvasView.zoomOut,
                borderRadius: BorderRadius.circular(12.r),
                child: SizedBox(
                  width: 38.r,
                  height: 38.r,
                  child: Icon(
                    Icons.remove,
                    color: AppColors.textPrimary,
                    size: 20.sp,
                  ),
                ),
              ),
            ],
          ),
        ),
        Gap(10.h),
        GestureDetector(
          onTap: () => MapCanvasView.locateUser(context),
          child: Container(
            width: 40.r,
            height: 40.r,
            decoration: BoxDecoration(
              color: AppColors.surface.withValues(alpha: 0.95),
              shape: BoxShape.circle,
              border: Border.all(
                color: AppColors.primary.withValues(alpha: 0.7),
                width: 1.4,
              ),
            ),
            child: Icon(
              Icons.gps_fixed,
              color: AppColors.primary,
              size: 20.sp,
            ),
          ),
        ),
      ],
    );
  }
}
