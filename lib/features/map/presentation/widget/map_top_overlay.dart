// ignore_for_file: deprecated_member_use

import 'package:explore_egypt/core/theme/app_colors.dart';
import 'package:explore_egypt/features/map/presentation/screens/map_screen.dart';
import 'package:explore_egypt/features/map/presentation/widget/map_pin_data.dart';
import 'package:explore_egypt/features/map/presentation/widget/map_search_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';

class MapTopOverlay extends StatelessWidget {
  const MapTopOverlay({super.key});

  Widget _buildFilterChip({
    required String label,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        padding: EdgeInsetsDirectional.symmetric(
          horizontal: 14.w,
          vertical: 7.h,
        ),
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
            color: isSelected ? AppColors.black : AppColors.textSecondary,
            fontSize: 12.sp,
            fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    Theme.of(context);
    final scope = MapScope.of(context);

    return SafeArea(
      bottom: false,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const MapSearchBar(),
          Gap(10.h),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                _buildFilterChip(
                  label: scope.isAr ? 'Ã˜Â¬Ã™â€¦Ã™Å Ã˜Â¹ Ã˜Â§Ã™â€žÃ™â€¦Ã™Ë†Ã˜Â§Ã™â€šÃ˜Â¹' : 'All Sites',
                  isSelected: scope.selectedFilter == MapFilterCategory.all,
                  onTap: () => scope.onFilterSelected(MapFilterCategory.all),
                ),
                Gap(8.w),
                _buildFilterChip(
                  label: scope.isAr ? 'Ã˜Â§Ã™â€žÃ™â€¦Ã˜Â¹Ã˜Â§Ã™â€žÃ™â€¦' : 'Landmarks',
                  isSelected:
                      scope.selectedFilter == MapFilterCategory.landmarks,
                  onTap: () =>
                      scope.onFilterSelected(MapFilterCategory.landmarks),
                ),
                Gap(8.w),
                _buildFilterChip(
                  label: scope.isAr ? 'Ã˜Â§Ã™â€žÃ™â€¦Ã˜ÂªÃ˜Â§Ã˜Â­Ã™Â' : 'Museums',
                  isSelected: scope.selectedFilter == MapFilterCategory.museums,
                  onTap: () =>
                      scope.onFilterSelected(MapFilterCategory.museums),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
