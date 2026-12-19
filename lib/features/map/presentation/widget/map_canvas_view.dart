// ignore_for_file: deprecated_member_use

import 'dart:async';

import 'package:explore_egypt/core/theme/app_colors.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:geolocator/geolocator.dart';
import 'package:latlong2/latlong.dart';

class MapCanvasView extends StatefulWidget {
  const MapCanvasView({super.key});

  static _MapCanvasViewState? _activeState;

  static void zoomIn() => _activeState?._zoomBy(1.0);
  static void zoomOut() => _activeState?._zoomBy(-1.0);
  static Future<void> locateUser(BuildContext context) async {
    await _activeState?._requestAndMoveToUserLocation(showFeedback: true);
  }

  @override
  State<MapCanvasView> createState() => _MapCanvasViewState();
}

class _MapCanvasViewState extends State<MapCanvasView> {
  static const LatLng _fallbackCenter = LatLng(30.0444, 31.2357);
  static const double _fallbackZoom = 11.5;
  static const double _userZoom = 16.0;
  static const double _minZoom = 5.0;
  static const double _maxZoom = 18.0;

  static const List<double> _darkTileMatrix = [
    -0.85,
    0,
    0,
    0,
    235,
    0,
    -0.85,
    0,
    0,
    235,
    0,
    0,
    -0.85,
    0,
    235,
    0,
    0,
    0,
    1,
    0,
  ];

  final MapController _mapController = MapController();
  StreamSubscription<Position>? _positionSubscription;
  LatLng? _userLocation;
  bool _isMapReady = false;
  bool _isLocating = false;

  @override
  void initState() {
    super.initState();
    MapCanvasView._activeState = this;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _requestAndMoveToUserLocation(showFeedback: true);
    });
  }

  @override
  void dispose() {
    _positionSubscription?.cancel();
    if (MapCanvasView._activeState == this) {
      MapCanvasView._activeState = null;
    }
    _mapController.dispose();
    super.dispose();
  }

  void _zoomBy(double delta) {
    if (!_isMapReady) return;
    final camera = _mapController.camera;
    final targetZoom = (camera.zoom + delta).clamp(_minZoom, _maxZoom);
    _mapController.move(camera.center, targetZoom);
  }

  void _moveToUser(LatLng target, {bool moveCamera = true}) {
    if (!mounted) return;
    setState(() => _userLocation = target);
    if (moveCamera && _isMapReady) {
      _mapController.move(target, _userZoom);
    }
  }

  Future<Position> _fetchExactPosition() async {
    try {
      return await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(
          accuracy: LocationAccuracy.best,
          timeLimit: Duration(seconds: 8),
        ),
      );
    } catch (_) {
      if (defaultTargetPlatform == TargetPlatform.android) {
        return Geolocator.getCurrentPosition(
          locationSettings: AndroidSettings(
            accuracy: LocationAccuracy.best,
            forceLocationManager: true,
            timeLimit: const Duration(seconds: 10),
          ),
        );
      }
      rethrow;
    }
  }

  void _startPositionStream() {
    _positionSubscription?.cancel();
    final settings = defaultTargetPlatform == TargetPlatform.android
        ? AndroidSettings(accuracy: LocationAccuracy.high, distanceFilter: 10)
        : const LocationSettings(
            accuracy: LocationAccuracy.high,
            distanceFilter: 10,
          );

    _positionSubscription =
        Geolocator.getPositionStream(locationSettings: settings)
            .listen((position) {
              final next = LatLng(position.latitude, position.longitude);
              final isFirstFix = _userLocation == null;
              _moveToUser(next, moveCamera: isFirstFix);
            }, onError: (_) {});
  }

  Future<void> _requestAndMoveToUserLocation({
    bool showFeedback = false,
  }) async {
    if (_isLocating || !mounted) return;
    setState(() => _isLocating = true);

    try {
      final isAr = Localizations.localeOf(context).languageCode == 'ar';

      var permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
      }

      if (permission == LocationPermission.denied) {
        if (showFeedback && mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                isAr
                    ? 'يجب السماح بإذن الموقع لعرض موقعك الحالي'
                    : 'Location permission is required to show your location',
              ),
              action: SnackBarAction(
                label: isAr ? 'سماح' : 'Allow',
                onPressed: () =>
                    _requestAndMoveToUserLocation(showFeedback: true),
              ),
            ),
          );
        }
        return;
      }

      if (permission == LocationPermission.deniedForever) {
        if (showFeedback && mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                isAr
                    ? 'تم رفض إذن الموقع بشكل دائم، افتح الإعدادات لتفعيله'
                    : 'Location permission is permanently denied',
              ),
              action: SnackBarAction(
                label: isAr ? 'الإعدادات' : 'Settings',
                onPressed: Geolocator.openAppSettings,
              ),
            ),
          );
        }
        return;
      }

      final serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        if (showFeedback && mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                isAr
                    ? 'يرجى تفعيل خدمة الموقع (GPS) لعرض موقعك بالضبط'
                    : 'Please turn on GPS to show your exact location',
              ),
              action: SnackBarAction(
                label: isAr ? 'تفعيل' : 'Enable',
                onPressed: Geolocator.openLocationSettings,
              ),
            ),
          );
        }
        return;
      }

      final lastKnown = await Geolocator.getLastKnownPosition();
      if (lastKnown != null && mounted) {
        _moveToUser(LatLng(lastKnown.latitude, lastKnown.longitude));
      }

      final position = await _fetchExactPosition();
      if (!mounted) return;
      _moveToUser(LatLng(position.latitude, position.longitude));
      _startPositionStream();
    } catch (_) {
      if (showFeedback && mounted && _userLocation == null) {
        final isAr = Localizations.localeOf(context).languageCode == 'ar';
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              isAr
                  ? 'تعذر تحديد الموقع الآن، تأكد من تفعيل الـ GPS وأعد المحاولة'
                  : 'Unable to get location right now. Make sure GPS is enabled.',
            ),
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() => _isLocating = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    Theme.of(context);
    final isAr = Localizations.localeOf(context).languageCode == 'ar';
    final isLight = AppColors.isLightMode;

    return Stack(
      fit: StackFit.expand,
      children: [
        FlutterMap(
          mapController: _mapController,
          options: MapOptions(
            initialCenter: _userLocation ?? _fallbackCenter,
            initialZoom: _userLocation != null ? _userZoom : _fallbackZoom,
            minZoom: _minZoom,
            maxZoom: _maxZoom,
            onMapReady: () {
              _isMapReady = true;
              if (_userLocation != null) {
                _mapController.move(_userLocation!, _userZoom);
              }
            },
          ),
          children: [
            TileLayer(
              urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
              userAgentPackageName: 'com.explore_egypt.app',
              tileBuilder: isLight
                  ? null
                  : (context, tileWidget, tile) => ColorFiltered(
                      colorFilter: const ColorFilter.matrix(_darkTileMatrix),
                      child: tileWidget,
                    ),
            ),
            MarkerLayer(
              markers: [
                if (_userLocation != null)
                  Marker(
                    point: _userLocation!,
                    width: 48.r,
                    height: 48.r,
                    alignment: Alignment.center,
                    child: Center(
                      child: Container(
                        width: 38.r,
                        height: 38.r,
                        decoration: BoxDecoration(
                          color: Colors.blueAccent.withValues(alpha: 0.25),
                          shape: BoxShape.circle,
                        ),
                        alignment: Alignment.center,
                        child: Container(
                          width: 16.r,
                          height: 16.r,
                          decoration: BoxDecoration(
                            color: Colors.blueAccent,
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: AppColors.white,
                              width: 2.5,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                Marker(
                  point: const LatLng(29.9792, 31.1342),
                  width: 140.w,
                  height: 36.h,
                  alignment: Alignment.center,
                  child: Center(
                    child: Container(
                      padding: EdgeInsetsDirectional.symmetric(
                        horizontal: 12.w,
                        vertical: 6.h,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.primary,
                        borderRadius: BorderRadius.circular(20.r),
                        border: Border.all(
                          color: AppColors.primaryLight,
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
                            Icons.account_balance_outlined,
                            size: 14.sp,
                            color: AppColors.black,
                          ),
                          Gap(5.w),
                          Text(
                            isAr ? 'أهرامات الجيزة' : 'Giza Pyramids',
                            style: TextStyle(
                              color: AppColors.black,
                              fontSize: 11.5.sp,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                Marker(
                  point: const LatLng(30.0478, 31.2336),
                  width: 140.w,
                  height: 36.h,
                  alignment: Alignment.center,
                  child: Center(
                    child: Container(
                      padding: EdgeInsetsDirectional.symmetric(
                        horizontal: 12.w,
                        vertical: 6.h,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.surface.withValues(alpha: 0.95),
                        borderRadius: BorderRadius.circular(20.r),
                        border: Border.all(
                          color: AppColors.primary.withValues(alpha: 0.45),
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
                            Icons.museum_outlined,
                            size: 14.sp,
                            color: AppColors.primary,
                          ),
                          Gap(5.w),
                          Text(
                            isAr ? 'المتحف المصري' : 'Egyptian Museum',
                            style: TextStyle(
                              color: AppColors.textPrimary,
                              fontSize: 11.5.sp,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                Marker(
                  point: const LatLng(30.0299, 31.2615),
                  width: 140.w,
                  height: 36.h,
                  alignment: Alignment.center,
                  child: Center(
                    child: Container(
                      padding: EdgeInsetsDirectional.symmetric(
                        horizontal: 12.w,
                        vertical: 6.h,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.surface.withValues(alpha: 0.95),
                        borderRadius: BorderRadius.circular(20.r),
                        border: Border.all(
                          color: AppColors.primary.withValues(alpha: 0.45),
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
                            Icons.fort_outlined,
                            size: 14.sp,
                            color: AppColors.primary,
                          ),
                          Gap(5.w),
                          Text(
                            isAr ? 'قلعة القاهرة' : 'Cairo Citadel',
                            style: TextStyle(
                              color: AppColors.textPrimary,
                              fontSize: 11.5.sp,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
        if (_isLocating)
          PositionedDirectional(
            top: 120.h,
            start: 0,
            end: 0,
            child: Center(
              child: Container(
                padding: EdgeInsetsDirectional.symmetric(
                  horizontal: 14.w,
                  vertical: 8.h,
                ),
                decoration: BoxDecoration(
                  color: AppColors.surface.withValues(alpha: 0.95),
                  borderRadius: BorderRadius.circular(20.r),
                  border: Border.all(color: AppColors.border),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    SizedBox(
                      width: 14.r,
                      height: 14.r,
                      child: const CircularProgressIndicator(
                        strokeWidth: 2,
                        color: AppColors.primary,
                      ),
                    ),
                    Gap(8.w),
                    Text(
                      isAr ? 'جاري تحديد موقعك...' : 'Locating you...',
                      style: TextStyle(
                        color: AppColors.textPrimary,
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
      ],
    );
  }
}
