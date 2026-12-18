// ignore_for_file: deprecated_member_use

import 'package:explore_egypt/core/theme/app_colors.dart';
import 'package:explore_egypt/features/video/domain/entities/video_item.dart';
import 'package:explore_egypt/features/video/presentation/cubit/video_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';

class VideoCategoryBar extends StatelessWidget {
  const VideoCategoryBar({super.key});

  static const List<(VideoCategory, String)> _categories = [
    (VideoCategory.all, 'Ø§Ù„ÙƒÙ„'),
    (VideoCategory.documentaries, 'ÙˆØ«Ø§Ø¦Ù‚ÙŠØ§Øª'),
    (VideoCategory.historicalTrips, 'Ø±Ø­Ù„Ø§Øª ØªØ§Ø±ÙŠØ®ÙŠØ©'),
    (VideoCategory.nile, 'Ø§Ù„Ù†ÙŠÙ„'),
  ];

  @override
  Widget build(BuildContext context) {
    Theme.of(context);
    return BlocBuilder<VideoCubit, VideoState>(
      builder: (context, state) {
        final cubit = context.read<VideoCubit>();

        return SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: [
              for (var i = 0; i < _categories.length; i++) ...[
                if (i > 0) Gap(8.w),
                GestureDetector(
                  onTap: () => cubit.selectCategory(_categories[i].$1),
                  child: Container(
                    padding: EdgeInsetsDirectional.symmetric(
                      horizontal: 14.w,
                      vertical: 7.h,
                    ),
                    decoration: BoxDecoration(
                      color: state.selectedCategory == _categories[i].$1
                          ? AppColors.primary
                          : AppColors.surface,
                      borderRadius: BorderRadius.circular(20.r),
                      border: Border.all(
                        color: state.selectedCategory == _categories[i].$1
                            ? AppColors.primary
                            : AppColors.border,
                      ),
                    ),
                    child: Text(
                      _categories[i].$2,
                      style: TextStyle(
                        color: state.selectedCategory == _categories[i].$1
                            ? AppColors.black
                            : AppColors.textSecondary,
                        fontSize: 12.sp,
                        fontWeight: state.selectedCategory == _categories[i].$1
                            ? FontWeight.bold
                            : FontWeight.w500,
                      ),
                    ),
                  ),
                ),
              ],
            ],
          ),
        );
      },
    );
  }
}
