// ignore_for_file: deprecated_member_use

import 'package:explore_egypt/core/theme/app_colors.dart';
import 'package:explore_egypt/features/video/presentation/cubit/video_cubit.dart';
import 'package:explore_egypt/features/video/presentation/screens/video_library_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';

class VideoLibraryList extends StatelessWidget {
  const VideoLibraryList({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final scope = VideoLibraryScope.of(context);

    return BlocBuilder<VideoCubit, VideoState>(
      builder: (context, state) {
        final videos = scope.filteredVideos(state);

        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              'استكشف المزيد من الفيديو',
              style: textTheme.titleMedium?.copyWith(
                color: AppColors.textPrimary,
                fontSize: 16.sp,
                fontWeight: FontWeight.bold,
                fontFamily: 'Serif',
              ),
            ),
            Gap(12.h),
            ...videos.map(
              (video) => Padding(
                padding: EdgeInsetsDirectional.only(bottom: 12.h),
                child: GestureDetector(
                  onTap: () => scope.openVideo(context, video, state.videos),
                  child: Container(
                    padding: EdgeInsetsDirectional.all(10.r),
                    decoration: BoxDecoration(
                      color: AppColors.surface,
                      borderRadius: BorderRadius.circular(14.r),
                      border: Border.all(color: AppColors.border),
                    ),
                    child: Row(
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(10.r),
                          child: Image.asset(
                            video.thumbnailUrl,
                            width: 96.w,
                            height: 68.h,
                            fit: BoxFit.cover,
                            errorBuilder: (_, _, _) => Container(
                              width: 96.w,
                              height: 68.h,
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
                        Gap(12.w),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                video.categoryLabel,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  color: AppColors.primaryLight,
                                  fontSize: 11.sp,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              Gap(3.h),
                              Text(
                                video.title,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: textTheme.bodyMedium?.copyWith(
                                  color: AppColors.textPrimary,
                                  fontSize: 13.5.sp,
                                  fontWeight: FontWeight.bold,
                                  fontFamily: 'Serif',
                                ),
                              ),
                              Gap(3.h),
                              Text(
                                video.subtitle,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  color: AppColors.textSecondary,
                                  fontSize: 11.sp,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Gap(8.w),
                        Icon(
                          Icons.play_circle_outline,
                          color: AppColors.primary,
                          size: 24.sp,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}
