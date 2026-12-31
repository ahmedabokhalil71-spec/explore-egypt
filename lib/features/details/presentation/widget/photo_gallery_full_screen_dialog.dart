import 'package:explore_egypt/core/theme/app_colors.dart';
import 'package:explore_egypt/features/details/presentation/widget/photo_gallery_main_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class PhotoGalleryFullScreenDialog extends StatelessWidget {
  const PhotoGalleryFullScreenDialog({super.key});

  @override
  Widget build(BuildContext context) {
    Theme.of(context);

    return ValueListenableBuilder<int>(
      valueListenable: PhotoGalleryMainCard.selectedIndex,
      builder: (context, index, _) {
        return Dialog(
          backgroundColor: AppColors.surface,
          insetPadding: EdgeInsets.all(16.w),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16.r),
            side: const BorderSide(color: AppColors.primary, width: 1.5),
          ),
          child: Stack(
            alignment: AlignmentDirectional.topEnd,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(14.r),

                child: SizedBox(
                  height: 400.h, // زوّد الرقم حسب الارتفاع المطلوب
                  width: double.infinity,
                  child: InteractiveViewer(
                    child: Image.asset(
                      PhotoGalleryMainCard.images[index],
                      fit: BoxFit.cover,
                      errorBuilder: (_, _, _) => Container(
                        color: AppColors.surfaceElevated,
                        alignment: Alignment.center,
                        padding: EdgeInsetsDirectional.all(32.r),
                        child: Icon(
                          Icons.image_not_supported_outlined,
                          color: AppColors.primary,
                          size: 26.sp,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              Padding(
                padding: EdgeInsetsDirectional.all(8.r),
                child: IconButton(
                  onPressed: () => Navigator.of(context).pop(),
                  icon: Icon(
                    Icons.close,
                    color: AppColors.textPrimary,
                    size: 20.sp,
                  ),
                  style: IconButton.styleFrom(
                    backgroundColor: AppColors.surfaceElevated,
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
