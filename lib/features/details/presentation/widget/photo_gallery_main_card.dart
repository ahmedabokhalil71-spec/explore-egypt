import 'package:explore_egypt/core/constants/app_images.dart';
import 'package:explore_egypt/core/theme/app_colors.dart';
import 'package:explore_egypt/features/details/presentation/widget/photo_gallery_full_screen_dialog.dart';
import 'package:explore_egypt/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';

class PhotoGalleryMainCard extends StatelessWidget {
  const PhotoGalleryMainCard({super.key});

  static const List<String> images = [
    AppImages.karnak,
    AppImages.luxor,
    AppImages.templeNight,
    AppImages.pyramids,
    AppImages.cairo,
    AppImages.nile,
  ];

  static final ValueNotifier<int> selectedIndex = ValueNotifier<int>(0);

  static String get currentImage => images[selectedIndex.value];

  static void selectPhoto(int index) {
    if (index < 0 || index >= images.length) return;
    selectedIndex.value = index;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final textTheme = Theme.of(context).textTheme;

    return ValueListenableBuilder<int>(
      valueListenable: selectedIndex,
      builder: (context, index, _) {
        return Container(
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(16.r),
            border: Border.all(color: AppColors.border),
          ),
          clipBehavior: Clip.antiAlias,
          child: Column(
            children: [
              Stack(
                children: [
                  SizedBox(
                    height: 240.h,
                    width: double.infinity,
                    child: Image.asset(
                      images[index],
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
                  PositionedDirectional(
                    top: 12.h,
                    start: 12.w,
                    child: InkWell(
                      onTap: () {
                        showDialog<void>(
                          context: context,
                          builder: (_) => const PhotoGalleryFullScreenDialog(),
                        );
                      },
                      borderRadius: BorderRadius.circular(8.r),
                      child: Container(
                        width: 34.r,
                        height: 34.r,
                        decoration: BoxDecoration(
                          color: AppColors.black.withValues(alpha: 0.6),
                          borderRadius: BorderRadius.circular(8.r),
                          border: Border.all(color: AppColors.border),
                        ),
                        child: Icon(
                          Icons.fullscreen,
                          color: AppColors.white,
                          size: 20.sp,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              Container(
                padding: EdgeInsetsDirectional.symmetric(
                  horizontal: 14.w,
                  vertical: 12.h,
                ),
                color: AppColors.surface,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(
                        l10n.destKarnakTitle,
                        style: textTheme.bodyMedium?.copyWith(
                          fontSize: 13.5.sp,
                          fontWeight: FontWeight.bold,
                          fontFamily: 'Serif',
                          color: AppColors.textPrimary,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    Gap(8.w),
                    Text(
                      '${index + 1} / ${images.length}',
                      textDirection: TextDirection.ltr,
                      style: TextStyle(
                        fontSize: 12.5.sp,
                        fontWeight: FontWeight.bold,
                        color: AppColors.primary,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
