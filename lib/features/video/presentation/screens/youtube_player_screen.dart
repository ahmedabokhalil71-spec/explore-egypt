// ignore_for_file: deprecated_member_use

import 'package:explore_egypt/core/theme/app_colors.dart';
import 'package:explore_egypt/features/video/domain/entities/video_item.dart';
import 'package:explore_egypt/features/video/presentation/widget/youtube_guide_card.dart';
import 'package:explore_egypt/features/video/presentation/widget/youtube_player_header.dart';
import 'package:explore_egypt/features/video/presentation/widget/youtube_player_viewport.dart';
import 'package:explore_egypt/features/video/presentation/widget/youtube_related_videos_list.dart';
import 'package:explore_egypt/features/video/presentation/widget/youtube_video_info.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';

class YoutubePlayerScope extends InheritedWidget {
  const YoutubePlayerScope({
    super.key,
    required this.video,
    required this.relatedVideos,
    required super.child,
  });

  final VideoItem video;
  final List<VideoItem> relatedVideos;

  static YoutubePlayerScope of(BuildContext context) {
    final scope =
        context.dependOnInheritedWidgetOfExactType<YoutubePlayerScope>();
    assert(scope != null, 'No YoutubePlayerScope found in context.');
    return scope!;
  }

  @override
  bool updateShouldNotify(YoutubePlayerScope oldWidget) =>
      video != oldWidget.video || relatedVideos != oldWidget.relatedVideos;
}

class YoutubePlayerScreen extends StatelessWidget {
  const YoutubePlayerScreen({
    super.key,
    required this.video,
    required this.relatedVideos,
  });

  final VideoItem video;
  final List<VideoItem> relatedVideos;

  @override
  Widget build(BuildContext context) {
    Theme.of(context);
    return YoutubePlayerScope(
      video: video,
      relatedVideos: relatedVideos,
      child: Scaffold(
        backgroundColor: AppColors.background,
        body: SafeArea(
          child: SingleChildScrollView(
            padding: EdgeInsetsDirectional.symmetric(
              horizontal: 20.w,
              vertical: 14.h,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const YoutubePlayerHeader(),
                Gap(18.h),
                const YoutubePlayerViewport(),
                Gap(14.h),
                const YoutubeVideoInfo(),
                Gap(14.h),
                const YoutubeGuideCard(),
                Gap(20.h),
                const YoutubeRelatedVideosList(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
