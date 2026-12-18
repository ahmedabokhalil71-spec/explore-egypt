// ignore_for_file: deprecated_member_use

import 'package:explore_egypt/core/theme/app_colors.dart';
import 'package:explore_egypt/features/video/presentation/screens/youtube_player_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';

class YoutubeVideoInfo extends StatelessWidget {
  const YoutubeVideoInfo({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final video = YoutubePlayerScope.of(context).video;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          video.title,
          style: textTheme.titleMedium?.copyWith(
            color: AppColors.textPrimary,
            fontSize: 17.sp,
            fontWeight: FontWeight.bold,
            fontFamily: 'Serif',
          ),
        ),
        Gap(4.h),
        Text(
          video.viewsCount,
          style: TextStyle(
            color: AppColors.textSecondary,
            fontSize: 11.5.sp,
          ),
        ),
      ],
    );
  }
}
