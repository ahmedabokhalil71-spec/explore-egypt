// ignore_for_file: deprecated_member_use

import 'package:explore_egypt/core/theme/app_colors.dart';
import 'package:explore_egypt/features/video/presentation/widget/video_category_bar.dart';
import 'package:explore_egypt/features/video/presentation/widget/video_featured_card.dart';
import 'package:explore_egypt/features/video/presentation/widget/video_library_header.dart';
import 'package:explore_egypt/features/video/presentation/widget/video_library_list.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';

class VideoLibraryBody extends StatelessWidget {
  const VideoLibraryBody({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return SingleChildScrollView(
      padding: EdgeInsetsDirectional.symmetric(
        horizontal: 20.w,
        vertical: 14.h,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const VideoLibraryHeader(),
          Gap(18.h),
          const VideoCategoryBar(),
          Gap(20.h),
          Text(
            'الفيديو المميز',
            style: textTheme.titleMedium?.copyWith(
              color: AppColors.textPrimary,
              fontSize: 16.sp,
              fontWeight: FontWeight.bold,
              fontFamily: 'Serif',
            ),
          ),
          Gap(12.h),
          const VideoFeaturedCard(),
          Gap(22.h),
          const VideoLibraryList(),
        ],
      ),
    );
  }
}
