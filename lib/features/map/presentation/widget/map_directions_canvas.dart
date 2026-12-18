// ignore_for_file: deprecated_member_use

import 'package:explore_egypt/core/theme/app_colors.dart';
import 'package:explore_egypt/features/map/presentation/screens/map_directions_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:latlong2/latlong.dart';

class MapDirectionsCanvas extends StatelessWidget {
  const MapDirectionsCanvas({super.key});

  @override
  Widget build(BuildContext context) {
    final scope = MapDirectionsScope.of(context);
    final startLatLng = scope.startCoordinates;
    final destinationLatLng = scope.destinationCoordinates;
    final midPoint = LatLng(
      (startLatLng.latitude + destinationLatLng.latitude) / 2,
      (startLatLng.longitude + destinationLatLng.longitude) / 2,
    );
    final tileUrl = AppColors.isLightMode
        ? 'https://basemaps.cartocdn.com/light_all/{z}/{x}/{y}@2x.png'
        : 'https://basemaps.cartocdn.com/dark_all/{z}/{x}/{y}@2x.png';

    return FlutterMap(
      options: MapOptions(initialCenter: midPoint, initialZoom: 12.0),
      children: [
        TileLayer(
          urlTemplate: tileUrl,
          userAgentPackageName: 'com.explore_egypt.app',
        ),
        PolylineLayer(
          polylines: [
            Polyline(
              points: [
                startLatLng,
                LatLng(midPoint.latitude + 0.01, midPoint.longitude - 0.01),
                destinationLatLng,
              ],
              color: AppColors.primary,
              strokeWidth: 4.5,
            ),
          ],
        ),
        MarkerLayer(
          markers: [
            Marker(
              point: startLatLng,
              width: 24.r,
              height: 24.r,
              child: Container(
                decoration: BoxDecoration(
                  color: AppColors.primary,
                  shape: BoxShape.circle,
                  border: Border.all(color: AppColors.white, width: 2.5),
                ),
              ),
            ),
            Marker(
              point: destinationLatLng,
              width: 140.w,
              height: 36.h,
              child: Container(
                padding: EdgeInsetsDirectional.symmetric(
                  horizontal: 10.w,
                  vertical: 5.h,
                ),
                decoration: BoxDecoration(
                  color: AppColors.primary,
                  borderRadius: BorderRadius.circular(18.r),
                ),
                child: Center(
                  child: Text(
                    scope.destinationName,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: AppColors.black,
                      fontSize: 11.sp,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
