// ignore_for_file: deprecated_member_use

import 'package:explore_egypt/core/theme/app_colors.dart';
import 'package:explore_egypt/features/map/presentation/widget/map_directions_canvas.dart';
import 'package:explore_egypt/features/map/presentation/widget/map_directions_info_card.dart';
import 'package:explore_egypt/features/map/presentation/widget/map_directions_top_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:latlong2/latlong.dart';

class MapDirectionsScope extends InheritedWidget {
  const MapDirectionsScope({
    super.key,
    required this.destinationName,
    required this.distance,
    required this.duration,
    required this.startCoordinates,
    required this.destinationCoordinates,
    required this.isNavigating,
    required this.onToggleNavigation,
    required super.child,
  });

  final String destinationName;
  final String distance;
  final String duration;
  final LatLng startCoordinates;
  final LatLng destinationCoordinates;
  final bool isNavigating;
  final VoidCallback onToggleNavigation;

  static MapDirectionsScope of(BuildContext context) {
    final scope = context
        .dependOnInheritedWidgetOfExactType<MapDirectionsScope>();
    assert(scope != null, 'No MapDirectionsScope found in context.');
    return scope!;
  }

  @override
  bool updateShouldNotify(MapDirectionsScope oldWidget) {
    return destinationName != oldWidget.destinationName ||
        distance != oldWidget.distance ||
        duration != oldWidget.duration ||
        startCoordinates != oldWidget.startCoordinates ||
        destinationCoordinates != oldWidget.destinationCoordinates ||
        isNavigating != oldWidget.isNavigating;
  }
}

class MapDirectionsScreen extends StatefulWidget {
  const MapDirectionsScreen({
    super.key,
    this.destinationTitle,
    this.destinationLatLng,
  });

  final String? destinationTitle;
  final LatLng? destinationLatLng;

  @override
  State<MapDirectionsScreen> createState() => _MapDirectionsScreenState();
}

class _MapDirectionsScreenState extends State<MapDirectionsScreen> {
  static const LatLng _startLatLng = LatLng(30.0444, 31.2357);
  static const String _routeDistance = '12.4 Ã™Æ’Ã™â€¦';
  static const String _routeDuration = '18 Ã˜Â¯Ã™â€šÃ™Å Ã™â€šÃ˜Â©';
  bool _isNavigating = false;

  void _toggleNavigation() {
    setState(() => _isNavigating = !_isNavigating);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          _isNavigating
              ? 'Ã˜ÂªÃ™â€¦ Ã˜Â¨Ã˜Â¯Ã˜Â¡ Ã˜Â§Ã™â€žÃ™â€¦Ã™â€žÃ˜Â§Ã˜Â­Ã˜Â© Ã˜Â¥Ã™â€žÃ™â€° ${widget.destinationTitle}'
              : 'Ã˜ÂªÃ™â€¦ Ã˜Â¥Ã™Å Ã™â€šÃ˜Â§Ã™Â Ã˜Â§Ã™â€žÃ™â€¦Ã™â€žÃ˜Â§Ã˜Â­Ã˜Â©',
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    Theme.of(context);
    return MapDirectionsScope(
      destinationName: widget.destinationTitle ?? "",
      distance: _routeDistance,
      duration: _routeDuration,
      startCoordinates: _startLatLng,
      destinationCoordinates: widget.destinationLatLng ?? LatLng(0, 0),
      isNavigating: _isNavigating,
      onToggleNavigation: _toggleNavigation,
      child: Scaffold(
        backgroundColor: AppColors.background,
        body: Stack(
          fit: StackFit.expand,
          children: [
            const Positioned.fill(child: MapDirectionsCanvas()),
            PositionedDirectional(
              top: 12.h,
              start: 16.w,
              end: 16.w,
              child: const MapDirectionsTopBar(),
            ),
            PositionedDirectional(
              start: 16.w,
              end: 16.w,
              bottom: 20.h,
              child: const MapDirectionsInfoCard(),
            ),
          ],
        ),
      ),
    );
  }
}
