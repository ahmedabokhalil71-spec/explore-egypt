// ignore_for_file: deprecated_member_use

import 'package:explore_egypt/core/theme/app_colors.dart';
import 'package:explore_egypt/features/video/presentation/screens/video_player_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';

class VideoPlayerViewport extends StatelessWidget {
  const VideoPlayerViewport({super.key});

  @override
  Widget build(BuildContext context) {
    Theme.of(context);
    final scope = VideoPlayerScope.of(context);
    final video = scope.video;

    return Container(
      height: 210.h,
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
          Container(color: AppColors.black.withValues(alpha: 0.45)),
          Center(
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                IconButton(
                  icon: Icon(
                    Icons.replay_10,
                    color: AppColors.white,
                    size: 28.sp,
                  ),
                  onPressed: () {},
                ),
                Gap(12.w),
                GestureDetector(
                  onTap: scope.onTogglePlay,
                  child: Container(
                    width: 56.r,
                    height: 56.r,
                    decoration: const BoxDecoration(
                      color: AppColors.primary,
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      scope.isPlaying ? Icons.pause : Icons.play_arrow,
                      color: AppColors.black,
                      size: 32.sp,
                    ),
                  ),
                ),
                Gap(12.w),
                IconButton(
                  icon: Icon(
                    Icons.forward_10,
                    color: AppColors.white,
                    size: 28.sp,
                  ),
                  onPressed: () {},
                ),
              ],
            ),
          ),
          PositionedDirectional(
            start: 12.w,
            end: 12.w,
            bottom: 10.h,
            child: Column(
              children: [
                LinearProgressIndicator(
                  value: 0.38,
                  backgroundColor: AppColors.white.withValues(alpha: 0.24),
                  valueColor: const AlwaysStoppedAnimation<Color>(
                    AppColors.primary,
                  ),
                ),
                Gap(6.h),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      '04:50 / ${video.duration}',
                      style: TextStyle(
                        color: AppColors.white,
                        fontSize: 11.sp,
                      ),
                    ),
                    Icon(
                      Icons.fullscreen,
                      color: AppColors.white,
                      size: 18.sp,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
