import 'package:explore_egypt/core/constants/app_images.dart';
import 'package:explore_egypt/core/theme/app_colors.dart';
import 'package:explore_egypt/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';

class PhotoGalleryGrid extends StatelessWidget {
  const PhotoGalleryGrid({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final textTheme = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          l10n.destinationAllPhotosTitle,
          style: textTheme.titleMedium?.copyWith(
            fontSize: 15.sp,
            fontWeight: FontWeight.bold,
            fontFamily: 'Serif',
            color: AppColors.textPrimary,
          ),
        ),
        Gap(12.h),
        Row(
          children: [
            Expanded(
              child: _GalleryThumb(image: AppImages.karnak, isSelected: true),
            ),
            Gap(12.w),
            Expanded(
              child: _GalleryThumb(image: AppImages.luxor, isSelected: false),
            ),
          ],
        ),
        Gap(12.h),
        Row(
          children: [
            Expanded(
              child: _GalleryThumb(
                image: AppImages.templeNight,
                isSelected: false,
              ),
            ),
            Gap(12.w),
            Expanded(
              child: _GalleryThumb(
                image: AppImages.pyramids,
                isSelected: false,
              ),
            ),
          ],
        ),
        Gap(12.h),
        Row(
          children: [
            Expanded(
              child: _GalleryThumb(image: AppImages.cairo, isSelected: false),
            ),
            Gap(12.w),
            Expanded(
              child: _GalleryThumb(image: AppImages.nile, isSelected: false),
            ),
          ],
        ),
      ],
    );
  }
}

class _GalleryThumb extends StatelessWidget {
  final String image;
  final bool isSelected;

  const _GalleryThumb({required this.image, required this.isSelected});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 112.h,
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(14.r),
        border: Border.all(
          color: isSelected ? AppColors.primary : AppColors.border,
          width: isSelected ? 2.2 : 1,
        ),
      ),
      clipBehavior: Clip.antiAlias,
      child: Opacity(
        opacity: isSelected ? 1.0 : 0.72,
        child: Image.asset(
          image,
          fit: BoxFit.cover,
          errorBuilder: (_, _, _) => Container(
            color: AppColors.surfaceElevated,
            alignment: Alignment.center,
            child: Icon(
              Icons.image_not_supported_outlined,
              color: AppColors.primary,
              size: 26.sp,
            ),
          ),
        ),
      ),
    );
  }
}
