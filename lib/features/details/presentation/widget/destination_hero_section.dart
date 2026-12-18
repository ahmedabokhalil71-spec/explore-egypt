import 'package:explore_egypt/core/constants/app_images.dart';
import 'package:explore_egypt/core/theme/app_colors.dart';
import 'package:explore_egypt/features/details/presentation/screens/all_photo.dart';
import 'package:explore_egypt/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';

class DestinationHeroSection extends StatelessWidget {
  const DestinationHeroSection({super.key});

  @override
  Widget build(BuildContext context) {
    Theme.of(context);
    final l10n = AppLocalizations.of(context)!;

    return SizedBox(
      height: 290.h,
      width: double.infinity,
      child: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset(
            AppImages.karnak,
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
          DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  AppColors.background.withValues(alpha: 0.35),
                  Colors.transparent,
                  AppColors.background.withValues(alpha: 0.8),
                  AppColors.background,
                ],
                stops: const [0, 0.42, 0.82, 1],
              ),
            ),
          ),
          PositionedDirectional(
            top: 8.h,
            start: 16.w,
            end: 16.w,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Material(
                  color: AppColors.surface.withValues(alpha: 0.92),
                  shape: CircleBorder(
                    side: BorderSide(color: AppColors.border),
                  ),
                  child: IconButton(
                    tooltip: l10n.backButton,
                    onPressed: () => Navigator.of(context).maybePop(),
                    icon: Icon(
                      Icons.arrow_back,
                      color: AppColors.textPrimary,
                      size: 20.sp,
                    ),
                    constraints: BoxConstraints.tightFor(
                      width: 42.r,
                      height: 42.r,
                    ),
                    padding: EdgeInsets.zero,
                  ),
                ),
                Material(
                  color: AppColors.surface.withValues(alpha: 0.92),
                  shape: CircleBorder(
                    side: BorderSide(color: AppColors.border),
                  ),
                  child: IconButton(
                    tooltip: l10n.favoriteButton,
                    onPressed: () {},
                    icon: Icon(
                      Icons.favorite_border,
                      color: AppColors.primary,
                      size: 20.sp,
                    ),
                    constraints: BoxConstraints.tightFor(
                      width: 42.r,
                      height: 42.r,
                    ),
                    padding: EdgeInsets.zero,
                  ),
                ),
              ],
            ),
          ),
          PositionedDirectional(
            bottom: 14.h,
            end: 16.w,
            child: Material(
              color: AppColors.surface.withValues(alpha: 0.92),
              borderRadius: BorderRadius.circular(10.r),
              child: InkWell(
                onTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (_) => const PhotoGalleryScreen(),
                    ),
                  );
                },
                borderRadius: BorderRadius.circular(10.r),
                child: Container(
                  padding: EdgeInsetsDirectional.symmetric(
                    horizontal: 12.w,
                    vertical: 6.h,
                  ),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10.r),
                    border: Border.all(color: AppColors.border),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.photo_library_outlined,
                        color: AppColors.primary,
                        size: 15.sp,
                      ),
                      Gap(6.w),
                      Text(
                        l10n.destinationPhotoCount(6),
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
          ),
        ],
      ),
    );
  }
}
