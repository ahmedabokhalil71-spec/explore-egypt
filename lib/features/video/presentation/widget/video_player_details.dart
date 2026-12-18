// ignore_for_file: deprecated_member_use

import 'package:explore_egypt/core/theme/app_colors.dart';
import 'package:explore_egypt/features/video/presentation/screens/video_player_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';

class VideoPlayerDetails extends StatelessWidget {
  const VideoPlayerDetails({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final video = VideoPlayerScope.of(context).video;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          video.subtitle,
          style: TextStyle(
            color: AppColors.primaryLight,
            fontSize: 11.5.sp,
            fontWeight: FontWeight.w600,
          ),
        ),
        Gap(4.h),
        Text(
          video.title,
          style: textTheme.titleLarge?.copyWith(
            color: AppColors.textPrimary,
            fontSize: 18.sp,
            fontWeight: FontWeight.bold,
            fontFamily: 'Serif',
          ),
        ),
        Gap(8.h),
        Text(
          video.description,
          style: TextStyle(
            color: AppColors.textSecondary,
            fontSize: 13.sp,
            height: 1.5,
          ),
        ),
      ],
    );
  }
}
