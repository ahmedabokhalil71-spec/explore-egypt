// ignore_for_file: deprecated_member_use

import 'package:explore_egypt/core/theme/app_colors.dart';
import 'package:explore_egypt/features/map/presentation/screens/map_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';

class MapCanvasView extends StatelessWidget {
  const MapCanvasView({super.key});

  @override
  Widget build(BuildContext context) {
    Theme.of(context);
    final scope = MapScope.of(context);
    final tileUrl = AppColors.isLightMode
        ? 'https://basemaps.cartocdn.com/light_all/{z}/{x}/{y}@2x.png'
        : 'https://basemaps.cartocdn.com/dark_all/{z}/{x}/{y}@2x.png';

    return FlutterMap(
      mapController: scope.mapController,
      options: MapOptions(
        initialCenter: scope.initialCenter,
        initialZoom: scope.initialZoom,
        minZoom: scope.minZoom,
        maxZoom: scope.maxZoom,
      ),
      children: [
        TileLayer(
          urlTemplate: tileUrl,
          userAgentPackageName: 'com.explore_egypt.app',
        ),
        MarkerLayer(
          markers: scope.filteredPins.map((pin) {
            final isSelected = pin.id == scope.selectedPin.id;
            final label = scope.isAr ? pin.shortLabelAr : pin.shortLabelEn;

            return Marker(
              point: pin.latLng,
              width: 140.w,
              height: 36.h,
              alignment: Alignment.center,
              child: Center(
                child: GestureDetector(
                  onTap: () => scope.onPinSelected(pin),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 180),
                    padding: EdgeInsetsDirectional.symmetric(
                      horizontal: 12.w,
                      vertical: 6.h,
                    ),
                    decoration: BoxDecoration(
                      color: isSelected
                          ? AppColors.primary
                          : AppColors.surface.withValues(alpha: 0.95),
                      borderRadius: BorderRadius.circular(20.r),
                      border: Border.all(
                        color: isSelected
                            ? AppColors.primaryLight
                            : AppColors.primary.withValues(alpha: 0.45),
                        width: 1.2,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: AppColors.black.withValues(alpha: 0.35),
                          blurRadius: 8,
                          offset: const Offset(0, 3),
                        ),
                      ],
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          pin.icon,
                          size: 14.sp,
                          color: isSelected
                              ? AppColors.black
                              : AppColors.primary,
                        ),
                        Gap(5.w),
                        Text(
                          label,
                          style: TextStyle(
                            color: isSelected
                                ? AppColors.black
                                : AppColors.textPrimary,
                            fontSize: 11.5.sp,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }
}
