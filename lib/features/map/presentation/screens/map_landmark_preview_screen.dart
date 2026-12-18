// ignore_for_file: deprecated_member_use

import 'package:explore_egypt/core/constants/app_images.dart';
import 'package:explore_egypt/core/theme/app_colors.dart';
import 'package:explore_egypt/features/map/presentation/widget/map_landmark_canvas.dart';
import 'package:explore_egypt/features/map/presentation/widget/map_landmark_preview_card.dart';
import 'package:explore_egypt/features/map/presentation/widget/map_landmark_top_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:latlong2/latlong.dart';

class MapLandmarkScope extends InheritedWidget {
  const MapLandmarkScope({
    super.key,
    required this.id,
    required this.title,
    required this.location,
    required this.category,
    required this.rating,
    required this.imagePath,
    required this.coordinates,
    required this.description,
    required this.onLocate,
    required super.child,
  });

  final String id;
  final String title;
  final String location;
  final String category;
  final double rating;
  final String imagePath;
  final LatLng coordinates;
  final String description;
  final VoidCallback onLocate;

  static MapLandmarkScope of(BuildContext context) {
    final scope = context
        .dependOnInheritedWidgetOfExactType<MapLandmarkScope>();
    assert(scope != null, 'No MapLandmarkScope found in context.');
    return scope!;
  }

  @override
  bool updateShouldNotify(MapLandmarkScope oldWidget) {
    return id != oldWidget.id ||
        title != oldWidget.title ||
        location != oldWidget.location ||
        category != oldWidget.category ||
        rating != oldWidget.rating ||
        imagePath != oldWidget.imagePath ||
        coordinates != oldWidget.coordinates ||
        description != oldWidget.description;
  }
}

class MapLandmarkPreviewScreen extends StatelessWidget {
  const MapLandmarkPreviewScreen({
    super.key,
    required this.id,
    required this.title,
    required this.subtitle,
    required this.category,
    required this.rating,
    required this.imageUrl,
    required this.latLng,
  });

  final String id;
  final String title;
  final String subtitle;
  final String category;
  final double rating;
  final String imageUrl;
  final LatLng latLng;

  @override
  Widget build(BuildContext context) {
    Theme.of(context);
    final resolvedImagePath = imageUrl.startsWith('assets/')
        ? imageUrl
        : AppImages.pyramids;

    return MapLandmarkScope(
      id: id,
      title: title,
      location: subtitle,
      category: category,
      rating: rating,
      imagePath: resolvedImagePath,
      coordinates: latLng,
      description: subtitle,
      onLocate: () {},
      child: Scaffold(
        backgroundColor: AppColors.background,
        body: Stack(
          fit: StackFit.expand,
          children: [
            const Positioned.fill(child: MapLandmarkCanvas()),
            PositionedDirectional(
              top: 12.h,
              start: 16.w,
              end: 16.w,
              child: const MapLandmarkTopBar(),
            ),
            PositionedDirectional(
              start: 16.w,
              end: 16.w,
              bottom: 20.h,
              child: const MapLandmarkPreviewCard(),
            ),
          ],
        ),
      ),
    );
  }
}
