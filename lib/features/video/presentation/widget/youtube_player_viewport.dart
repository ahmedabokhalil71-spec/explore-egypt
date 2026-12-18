// ignore_for_file: deprecated_member_use

import 'package:explore_egypt/core/theme/app_colors.dart';
import 'package:explore_egypt/features/video/presentation/screens/youtube_player_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class YoutubePlayerViewport extends StatelessWidget {
  const YoutubePlayerViewport({super.key});

  @override
  Widget build(BuildContext context) {
    Theme.of(context);
    final video = YoutubePlayerScope.of(context).video;

    return Container(
      height: 205.h,
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: AppColors.border),
      ),
      clipBehavior: Clip.antiAlias,
      child: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset(
            video.thumbnailUrl,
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
          Container(color: AppColors.black.withValues(alpha: 0.35)),
          Center(
            child: Container(
              width: 56.r,
              height: 56.r,
              decoration: const BoxDecoration(
                color: AppColors.primary,
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.play_arrow,
                color: AppColors.black,
                size: 32.sp,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
