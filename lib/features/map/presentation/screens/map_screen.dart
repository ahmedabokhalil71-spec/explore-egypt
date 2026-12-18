import 'package:explore_egypt/core/theme/app_colors.dart';
import 'package:explore_egypt/features/map/presentation/screens/map_landmark_preview_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:latlong2/latlong.dart';

enum _MapFilterCategory { all, landmarks, museums }

class _MapPinData {
  const _MapPinData({
    required this.id,
    required this.shortLabelAr,
    required this.shortLabelEn,
    required this.titleAr,
    required this.titleEn,
    required this.distanceCityAr,
    required this.distanceCityEn,
    required this.categoryLabelAr,
    required this.categoryLabelEn,
    required this.rating,
    required this.category,
    required this.icon,
    required this.latLng,
    required this.imageUrl,
  });

  final String id;
  final String shortLabelAr;
  final String shortLabelEn;
  final String titleAr;
  final String titleEn;
  final String distanceCityAr;
  final String distanceCityEn;
  final String categoryLabelAr;
  final String categoryLabelEn;
  final double rating;
  final _MapFilterCategory category;
  final IconData icon;
  final LatLng latLng;
  final String imageUrl;
}

class MapScreen extends StatefulWidget {
  const MapScreen({super.key});

  @override
  State<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> {
  final TextEditingController _searchController = TextEditingController();
  final MapController _mapController = MapController();

  _MapFilterCategory _selectedFilter = _MapFilterCategory.all;
  String _selectedPinId = 'giza_pyramids';
  String _searchQuery = '';

  static const LatLng _initialCenter = LatLng(30.015, 31.20);
  static const double _initialZoom = 11.5;
  static const double _minZoom = 5.0;
  static const double _maxZoom = 18.0;

  static const List<_MapPinData> _pins = [
    _MapPinData(
      id: 'giza_pyramids',
      shortLabelAr: 'أهرامات الجيزة',
      shortLabelEn: 'Giza Pyramids',
      titleAr: 'الأهرامات العظيمة وأبو الهول',
      titleEn: 'Great Pyramids & Sphinx',
      distanceCityAr: 'على بعد 12 كم • الجيزة',
      distanceCityEn: '12 km away • Giza',
      categoryLabelAr: 'موقع تاريخي',
      categoryLabelEn: 'Historical Site',
      rating: 4.9,
      category: _MapFilterCategory.landmarks,
      icon: Icons.account_balance_outlined,
      latLng: LatLng(29.9792, 31.1342),
      imageUrl:
          'https://images.unsplash.com/photo-1503177119275-0aa32b3a9368?auto=format&fit=crop&w=400&q=80',
    ),
    _MapPinData(
      id: 'egyptian_museum',
      shortLabelAr: 'المتحف المصري',
      shortLabelEn: 'Egyptian Museum',
      titleAr: 'المتحف المصري بالتحرير',
      titleEn: 'The Egyptian Museum',
      distanceCityAr: 'على بعد 3.5 كم • القاهرة',
      distanceCityEn: '3.5 km away • Cairo',
      categoryLabelAr: 'متحف أثري',
      categoryLabelEn: 'Archaeological Museum',
      rating: 4.8,
      category: _MapFilterCategory.museums,
      icon: Icons.museum_outlined,
      latLng: LatLng(30.0478, 31.2336),
      imageUrl:
          'https://images.unsplash.com/photo-1572252009286-268acec5ca0a?auto=format&fit=crop&w=400&q=80',
    ),
    _MapPinData(
      id: 'cairo_citadel',
      shortLabelAr: 'قلعة القاهرة',
      shortLabelEn: 'Cairo Citadel',
      titleAr: 'قلعة صلاح الدين الأيوبي',
      titleEn: 'Citadel of Saladin',
      distanceCityAr: 'على بعد 6 كم • القاهرة',
      distanceCityEn: '6 km away • Cairo',
      categoryLabelAr: 'معلم تاريخي',
      categoryLabelEn: 'Historical Landmark',
      rating: 4.7,
      category: _MapFilterCategory.landmarks,
      icon: Icons.fort_outlined,
      latLng: LatLng(30.0299, 31.2615),
      imageUrl:
          'https://images.unsplash.com/photo-1539768942893-daf53e448371?auto=format&fit=crop&w=400&q=80',
    ),
  ];

  @override
  void dispose() {
    _searchController.dispose();
    _mapController.dispose();
    super.dispose();
  }

  List<_MapPinData> get _filteredPins {
    final query = _searchQuery.trim().toLowerCase();
    return _pins.where((pin) {
      final matchesCategory = _selectedFilter == _MapFilterCategory.all ||
          pin.category == _selectedFilter;
      if (!matchesCategory) return false;
      if (query.isEmpty) return true;
      return pin.shortLabelAr.toLowerCase().contains(query) ||
          pin.shortLabelEn.toLowerCase().contains(query) ||
          pin.titleAr.toLowerCase().contains(query) ||
          pin.titleEn.toLowerCase().contains(query);
    }).toList();
  }

  _MapPinData get _selectedPin {
    final visible = _filteredPins;
    for (final pin in visible) {
      if (pin.id == _selectedPinId) return pin;
    }
    if (visible.isNotEmpty) return visible.first;
    return _pins.first;
  }

  void _zoomBy(double delta) {
    final camera = _mapController.camera;
    final targetZoom = (camera.zoom + delta).clamp(_minZoom, _maxZoom);
    _mapController.move(camera.center, targetZoom);
  }

  void _resetMap() {
    _mapController.move(_initialCenter, _initialZoom);
  }

  void _selectPin(_MapPinData pin) {
    setState(() {
      _selectedPinId = pin.id;
    });
    _mapController.move(pin.latLng, _mapController.camera.zoom);
  }

  @override
  Widget build(BuildContext context) {
    final isAr = Localizations.localeOf(context).languageCode == 'ar';
    final visiblePins = _filteredPins;
    final activePin = _selectedPin;
    final tileUrl = AppColors.isLightMode
        ? 'https://basemaps.cartocdn.com/light_all/{z}/{x}/{y}@2x.png'
        : 'https://basemaps.cartocdn.com/dark_all/{z}/{x}/{y}@2x.png';

    return SizedBox.expand(
      child: Stack(
        fit: StackFit.expand,
        children: [
          // FlutterMap with dark/light CartoDB tiles & interactive markers
          Positioned.fill(
            child: FlutterMap(
              mapController: _mapController,
              options: const MapOptions(
                initialCenter: _initialCenter,
                initialZoom: _initialZoom,
                minZoom: _minZoom,
                maxZoom: _maxZoom,
              ),
              children: [
                TileLayer(
                  urlTemplate: tileUrl,
                  userAgentPackageName: 'com.explore_egypt.app',
                ),
                MarkerLayer(
                  markers: visiblePins.map((pin) {
                    final isSelected = pin.id == activePin.id;
                    return Marker(
                      point: pin.latLng,
                      width: 140.w,
                      height: 36.h,
                      alignment: Alignment.center,
                      child: Center(
                        child: _MapPinChip(
                          label: isAr ? pin.shortLabelAr : pin.shortLabelEn,
                          icon: pin.icon,
                          isSelected: isSelected,
                          onTap: () => _selectPin(pin),
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ],
            ),
          ),

          // Top search bar & filter chips
          Positioned(
            top: 12.h,
            left: 16.w,
            right: 16.w,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _MapSearchBar(
                  controller: _searchController,
                  hintText: isAr
                      ? 'ابحث في خريطة مصر...'
                      : 'Search Egypt map...',
                  onChanged: (value) {
                    setState(() {
                      _searchQuery = value;
                    });
                  },
                ),
                SizedBox(height: 10.h),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      _FilterChipButton(
                        label: isAr ? 'جميع المواقع' : 'All Sites',
                        isSelected:
                            _selectedFilter == _MapFilterCategory.all,
                        onTap: () => setState(
                          () => _selectedFilter = _MapFilterCategory.all,
                        ),
                      ),
                      SizedBox(width: 8.w),
                      _FilterChipButton(
                        label: isAr ? 'المعالم' : 'Landmarks',
                        isSelected:
                            _selectedFilter == _MapFilterCategory.landmarks,
                        onTap: () => setState(
                          () =>
                              _selectedFilter = _MapFilterCategory.landmarks,
                        ),
                      ),
                      SizedBox(width: 8.w),
                      _FilterChipButton(
                        label: isAr ? 'المتاحف' : 'Museums',
                        isSelected:
                            _selectedFilter == _MapFilterCategory.museums,
                        onTap: () => setState(
                          () => _selectedFilter = _MapFilterCategory.museums,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // Zoom & recenter controls
          Positioned(
            left: isAr ? 16.w : null,
            right: isAr ? null : 16.w,
            bottom: 132.h,
            child: Column(
              children: [
                Container(
                  decoration: BoxDecoration(
                    color: AppColors.surface.withValues(alpha: 0.95),
                    borderRadius: BorderRadius.circular(14.r),
                    border: Border.all(color: AppColors.border),
                  ),
                  child: Column(
                    children: [
                      _MapControlButton(
                        icon: Icons.add,
                        onTap: () => _zoomBy(1.0),
                      ),
                      Divider(
                        height: 1,
                        thickness: 1,
                        color: AppColors.border,
                      ),
                      _MapControlButton(
                        icon: Icons.remove,
                        onTap: () => _zoomBy(-1.0),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 10.h),
                GestureDetector(
                  onTap: _resetMap,
                  child: Container(
                    width: 40.w,
                    height: 40.w,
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
            ),
          ),

          // Bottom destination preview card
          Positioned(
            left: 16.w,
            right: 16.w,
            bottom: 16.h,
            child: GestureDetector(
              onTap: () {
                Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => MapLandmarkPreviewScreen(
                      id: activePin.id,
                      title: isAr ? activePin.titleAr : activePin.titleEn,
                      subtitle: isAr
                          ? activePin.distanceCityAr
                          : activePin.distanceCityEn,
                      category: isAr
                          ? activePin.categoryLabelAr
                          : activePin.categoryLabelEn,
                      rating: activePin.rating,
                      imageUrl: activePin.imageUrl,
                      latLng: activePin.latLng,
                    ),
                  ),
                );
              },
              child: _DestinationPreviewCard(
                pin: activePin,
                isAr: isAr,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _MapSearchBar extends StatelessWidget {
  const _MapSearchBar({
    required this.controller,
    required this.hintText,
    required this.onChanged,
  });

  final TextEditingController controller;
  final String hintText;
  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 46.h,
      decoration: BoxDecoration(
        color: AppColors.surface.withValues(alpha: 0.95),
        borderRadius: BorderRadius.circular(14.r),
        border: Border.all(color: AppColors.border),
      ),
      child: TextField(
        controller: controller,
        onChanged: onChanged,
        style: TextStyle(
          color: AppColors.textPrimary,
          fontSize: 13.sp,
        ),
        decoration: InputDecoration(
          hintText: hintText,
          hintStyle: TextStyle(
            color: AppColors.textSecondary,
            fontSize: 13.sp,
          ),
          prefixIcon: Icon(
            Icons.search,
            color: AppColors.primary,
            size: 20.sp,
          ),
          border: InputBorder.none,
          contentPadding: EdgeInsets.symmetric(vertical: 12.h),
        ),
      ),
    );
  }
}

class _FilterChipButton extends StatelessWidget {
  const _FilterChipButton({
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 7.h),
        decoration: BoxDecoration(
          color: isSelected
              ? AppColors.primary
              : AppColors.surface.withValues(alpha: 0.95),
          borderRadius: BorderRadius.circular(20.r),
          border: Border.all(
            color: isSelected ? AppColors.primary : AppColors.border,
          ),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: isSelected ? Colors.black : AppColors.textSecondary,
            fontSize: 12.sp,
            fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
          ),
        ),
      ),
    );
  }
}

class _MapPinChip extends StatelessWidget {
  const _MapPinChip({
    required this.label,
    required this.icon,
    required this.isSelected,
    required this.onTap,
  });

  final String label;
  final IconData icon;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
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
              color: Colors.black.withValues(alpha: 0.35),
              blurRadius: 8,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              size: 14.sp,
              color: isSelected ? Colors.black : AppColors.primary,
            ),
            SizedBox(width: 5.w),
            Text(
              label,
              style: TextStyle(
                color: isSelected ? Colors.black : AppColors.textPrimary,
                fontSize: 11.5.sp,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _MapControlButton extends StatelessWidget {
  const _MapControlButton({
    required this.icon,
    required this.onTap,
  });

  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12.r),
      child: SizedBox(
        width: 38.w,
        height: 38.w,
        child: Icon(
          icon,
          color: AppColors.textPrimary,
          size: 20.sp,
        ),
      ),
    );
  }
}

class _DestinationPreviewCard extends StatelessWidget {
  const _DestinationPreviewCard({
    required this.pin,
    required this.isAr,
  });

  final _MapPinData pin;
  final bool isAr;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(12.w),
      decoration: BoxDecoration(
        color: AppColors.surface.withValues(alpha: 0.97),
        borderRadius: BorderRadius.circular(18.r),
        border: Border.all(color: AppColors.border),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.45),
            blurRadius: 16,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(12.r),
            child: Image.network(
              pin.imageUrl,
              width: 72.w,
              height: 68.h,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  width: 72.w,
                  height: 68.h,
                  color: AppColors.surfaceElevated,
                  child: Icon(
                    pin.icon,
                    color: AppColors.primary,
                    size: 28.sp,
                  ),
                );
              },
            ),
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  isAr ? pin.distanceCityAr : pin.distanceCityEn,
                  style: TextStyle(
                    color: AppColors.primary,
                    fontSize: 11.sp,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                SizedBox(height: 3.h),
                Text(
                  isAr ? pin.titleAr : pin.titleEn,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: AppColors.textPrimary,
                    fontSize: 14.5.sp,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                SizedBox(height: 4.h),
                Row(
                  children: [
                    Icon(
                      Icons.star,
                      color: AppColors.primary,
                      size: 14.sp,
                    ),
                    SizedBox(width: 4.w),
                    Text(
                      '${pin.rating} • ${isAr ? pin.categoryLabelAr : pin.categoryLabelEn}',
                      style: TextStyle(
                        color: AppColors.textSecondary,
                        fontSize: 11.5.sp,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          Icon(
            Icons.chevron_right,
            color: AppColors.primary,
            size: 22.sp,
          ),
        ],
      ),
    );
  }
}
