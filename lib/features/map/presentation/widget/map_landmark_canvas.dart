// ignore_for_file: deprecated_member_use

import 'package:explore_egypt/core/theme/app_colors.dart';
import 'package:explore_egypt/features/map/presentation/screens/map_landmark_preview_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';

class MapLandmarkCanvas extends StatelessWidget {
  const MapLandmarkCanvas({super.key});

  @override
  Widget build(BuildContext context) {
    final scope = MapLandmarkScope.of(context);
    final tileUrl = AppColors.isLightMode
        ? 'https://basemaps.cartocdn.com/light_all/{z}/{x}/{y}@2x.png'
        : 'https://basemaps.cartocdn.com/dark_all/{z}/{x}/{y}@2x.png';

    return FlutterMap(
      options: MapOptions(initialCenter: scope.coordinates, initialZoom: 13.5),
      children: [
        TileLayer(
          urlTemplate: tileUrl,
          userAgentPackageName: 'com.explore_egypt.app',
        ),
        MarkerLayer(
          markers: [
            Marker(
              point: scope.coordinates,
              width: 140.w,
              height: 38.h,
              child: Container(
                padding: EdgeInsetsDirectional.symmetric(
                  horizontal: 12.w,
                  vertical: 6.h,
                ),
                decoration: BoxDecoration(
                  color: AppColors.primary,
                  borderRadius: BorderRadius.circular(20.r),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.location_on,
                      color: AppColors.black,
                      size: 14.sp,
                    ),
                    Gap(4.w),
                    Flexible(
                      child: Text(
                        scope.title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          color: AppColors.black,
                          fontSize: 11.sp,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
