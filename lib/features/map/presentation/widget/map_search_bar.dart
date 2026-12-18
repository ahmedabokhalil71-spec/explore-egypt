// ignore_for_file: deprecated_member_use

import 'package:explore_egypt/core/theme/app_colors.dart';
import 'package:explore_egypt/features/map/presentation/screens/map_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class MapSearchBar extends StatelessWidget {
  const MapSearchBar({super.key});

  @override
  Widget build(BuildContext context) {
    Theme.of(context);
    final scope = MapScope.of(context);
    final hintText = scope.isAr ? 'Ã˜Â§Ã˜Â¨Ã˜Â­Ã˜Â« Ã™ÂÃ™Å  Ã˜Â®Ã˜Â±Ã™Å Ã˜Â·Ã˜Â© Ã™â€¦Ã˜ÂµÃ˜Â±...' : 'Search Egypt map...';

    return Container(
      height: 46.h,
      decoration: BoxDecoration(
        color: AppColors.surface.withValues(alpha: 0.95),
        borderRadius: BorderRadius.circular(14.r),
        border: Border.all(color: AppColors.border),
      ),
      child: TextField(
        controller: scope.searchController,
        onChanged: scope.onSearchChanged,
        style: TextStyle(color: AppColors.textPrimary, fontSize: 13.sp),
        decoration: InputDecoration(
          hintText: hintText,
          hintStyle: TextStyle(color: AppColors.textSecondary, fontSize: 13.sp),
          prefixIcon: Icon(Icons.search, color: AppColors.primary, size: 20.sp),
          border: InputBorder.none,
          contentPadding: EdgeInsetsDirectional.symmetric(vertical: 12.h),
        ),
      ),
    );
  }
}
