// ignore_for_file: deprecated_member_use

import 'package:explore_egypt/core/theme/app_colors.dart';
import 'package:explore_egypt/features/map/presentation/screens/map_landmark_preview_screen.dart';
import 'package:explore_egypt/features/map/presentation/widget/map_canvas_view.dart';
import 'package:explore_egypt/features/map/presentation/widget/map_destination_preview_card.dart';
import 'package:explore_egypt/features/map/presentation/widget/map_pin_data.dart';
import 'package:explore_egypt/features/map/presentation/widget/map_top_overlay.dart';
import 'package:explore_egypt/features/map/presentation/widget/map_zoom_controls.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:latlong2/latlong.dart';

class MapScope extends InheritedWidget {
  const MapScope({
    super.key,
    required this.mapController,
    required this.searchController,
    required this.initialCenter,
    required this.initialZoom,
    required this.minZoom,
    required this.maxZoom,
    required this.selectedFilter,
    required this.selectedPin,
    required this.filteredPins,
    required this.isAr,
    required this.onFilterSelected,
    required this.onPinSelected,
    required this.onSearchChanged,
    required this.onZoomIn,
    required this.onZoomOut,
    required this.onRecenter,
    required this.onOpenLandmarkPreview,
    required super.child,
  });

  final MapController mapController;
  final TextEditingController searchController;
  final LatLng initialCenter;
  final double initialZoom;
  final double minZoom;
  final double maxZoom;
  final MapFilterCategory selectedFilter;
  final MapPinData selectedPin;
  final List<MapPinData> filteredPins;
  final bool isAr;
  final ValueChanged<MapFilterCategory> onFilterSelected;
  final ValueChanged<MapPinData> onPinSelected;
  final ValueChanged<String> onSearchChanged;
  final VoidCallback onZoomIn;
  final VoidCallback onZoomOut;
  final VoidCallback onRecenter;
  final VoidCallback onOpenLandmarkPreview;

  static MapScope of(BuildContext context) {
    final scope = context.dependOnInheritedWidgetOfExactType<MapScope>();
    assert(scope != null, 'No MapScope found in context.');
    return scope!;
  }

  @override
  bool updateShouldNotify(MapScope oldWidget) {
    return mapController != oldWidget.mapController ||
        searchController != oldWidget.searchController ||
        initialCenter != oldWidget.initialCenter ||
        initialZoom != oldWidget.initialZoom ||
        minZoom != oldWidget.minZoom ||
        maxZoom != oldWidget.maxZoom ||
        selectedFilter != oldWidget.selectedFilter ||
        selectedPin.id != oldWidget.selectedPin.id ||
        !listEquals(filteredPins, oldWidget.filteredPins) ||
        isAr != oldWidget.isAr;
  }
}

class MapScreen extends StatefulWidget {
  const MapScreen({super.key});

  @override
  State<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> {
  final TextEditingController _searchController = TextEditingController();
  final MapController _mapController = MapController();

  MapFilterCategory _selectedFilter = MapFilterCategory.all;
  String _selectedPinId = 'giza_pyramids';
  String _searchQuery = '';

  static const LatLng _initialCenter = LatLng(30.015, 31.20);
  static const double _initialZoom = 11.5;
  static const double _minZoom = 5.0;
  static const double _maxZoom = 18.0;

  @override
  void dispose() {
    _searchController.dispose();
    _mapController.dispose();
    super.dispose();
  }

  List<MapPinData> get _filteredPins {
    final query = _searchQuery.trim().toLowerCase();
    return kMapPins.where((pin) {
      final matchesCategory =
          _selectedFilter == MapFilterCategory.all ||
          pin.category == _selectedFilter;
      if (!matchesCategory) return false;
      if (query.isEmpty) return true;
      return pin.shortLabelAr.toLowerCase().contains(query) ||
          pin.shortLabelEn.toLowerCase().contains(query) ||
          pin.titleAr.toLowerCase().contains(query) ||
          pin.titleEn.toLowerCase().contains(query);
    }).toList();
  }

  MapPinData get _selectedPin {
    final visible = _filteredPins;
    for (final pin in visible) {
      if (pin.id == _selectedPinId) return pin;
    }
    if (visible.isNotEmpty) return visible.first;
    return kMapPins.first;
  }

  void _zoomBy(double delta) {
    final camera = _mapController.camera;
    final targetZoom = (camera.zoom + delta).clamp(_minZoom, _maxZoom);
    _mapController.move(camera.center, targetZoom);
  }

  void _resetMap() {
    _mapController.move(_initialCenter, _initialZoom);
  }

  void _selectPin(MapPinData pin) {
    setState(() => _selectedPinId = pin.id);
    _mapController.move(pin.latLng, _mapController.camera.zoom);
  }

  void _openLandmarkPreview(MapPinData pin, bool isAr) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => MapLandmarkPreviewScreen(
          id: pin.id,
          title: isAr ? pin.titleAr : pin.titleEn,
          subtitle: isAr ? pin.distanceCityAr : pin.distanceCityEn,
          category: isAr ? pin.categoryLabelAr : pin.categoryLabelEn,
          rating: pin.rating,
          imageUrl: pin.imagePath,
          latLng: pin.latLng,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    Theme.of(context);
    final isAr = Localizations.localeOf(context).languageCode == 'ar';
    final visiblePins = _filteredPins;
    final activePin = _selectedPin;

    return MapScope(
      mapController: _mapController,
      searchController: _searchController,
      initialCenter: _initialCenter,
      initialZoom: _initialZoom,
      minZoom: _minZoom,
      maxZoom: _maxZoom,
      selectedFilter: _selectedFilter,
      selectedPin: activePin,
      filteredPins: visiblePins,
      isAr: isAr,
      onFilterSelected: (filter) => setState(() => _selectedFilter = filter),
      onPinSelected: _selectPin,
      onSearchChanged: (value) => setState(() => _searchQuery = value),
      onZoomIn: () => _zoomBy(1.0),
      onZoomOut: () => _zoomBy(-1.0),
      onRecenter: _resetMap,
      onOpenLandmarkPreview: () => _openLandmarkPreview(activePin, isAr),
      child: Scaffold(
        backgroundColor: AppColors.background,
        body: Stack(
          fit: StackFit.expand,
          children: [
            const Positioned.fill(child: MapCanvasView()),
            PositionedDirectional(
              top: 12.h,
              start: 16.w,
              end: 16.w,
              child: const MapTopOverlay(),
            ),
            PositionedDirectional(
              end: 16.w,
              bottom: 132.h,
              child: const MapZoomControls(),
            ),
            PositionedDirectional(
              start: 16.w,
              end: 16.w,
              bottom: 16.h,
              child: const MapDestinationPreviewCard(),
            ),
          ],
        ),
      ),
    );
  }
}
