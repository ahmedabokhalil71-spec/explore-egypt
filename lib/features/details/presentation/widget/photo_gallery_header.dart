import 'package:explore_egypt/core/theme/app_colors.dart';
import 'package:explore_egypt/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';

class PhotoGalleryHeader extends StatelessWidget {
  const PhotoGalleryHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final textTheme = Theme.of(context).textTheme;

    return Stack(
      alignment: Alignment.center,
      children: [
        Column(
          children: [
            Text(
              l10n.destinationPhotoGalleryTitle,
              style: textTheme.titleMedium?.copyWith(
                fontSize: 18.sp,
                fontWeight: FontWeight.bold,
                fontFamily: 'Serif',
                color: AppColors.textPrimary,
              ),
            ),
            Gap(2.h),
            Text(
              l10n.destKarnakTitle,
              style: textTheme.bodySmall?.copyWith(
                fontSize: 12.sp,
                color: AppColors.textSecondary,
              ),
            ),
            Gap(2.h),
            Text(
              l10n.destinationPhotoCount(6),
              style: TextStyle(
                fontSize: 12.sp,
                fontWeight: FontWeight.w600,
                color: AppColors.primary,
              ),
            ),
          ],
        ),
        Align(
          alignment: Alignment.centerLeft,
          child: Material(
            color: AppColors.surface,
            shape: CircleBorder(side: BorderSide(color: AppColors.border)),
            child: IconButton(
              tooltip: l10n.backButton,
              onPressed: () => Navigator.of(context).maybePop(),
              padding: EdgeInsets.zero,
              constraints: BoxConstraints.tightFor(width: 38.r, height: 38.r),
              icon: Icon(
                Icons.arrow_forward,
                size: 18.sp,
                color: AppColors.textPrimary,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
