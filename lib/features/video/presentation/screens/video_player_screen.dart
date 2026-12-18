// ignore_for_file: deprecated_member_use

import 'package:explore_egypt/core/theme/app_colors.dart';
import 'package:explore_egypt/features/video/domain/entities/video_item.dart';
import 'package:explore_egypt/features/video/presentation/widget/video_player_details.dart';
import 'package:explore_egypt/features/video/presentation/widget/video_player_header.dart';
import 'package:explore_egypt/features/video/presentation/widget/video_player_viewport.dart';
import 'package:explore_egypt/features/video/presentation/widget/video_up_next_list.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';

class VideoPlayerScope extends InheritedWidget {
  const VideoPlayerScope({
    super.key,
    required this.video,
    required this.upNext,
    required this.isPlaying,
    required this.onTogglePlay,
    required super.child,
  });

  final VideoItem video;
  final List<VideoItem> upNext;
  final bool isPlaying;
  final VoidCallback onTogglePlay;

  static VideoPlayerScope of(BuildContext context) {
    final scope =
        context.dependOnInheritedWidgetOfExactType<VideoPlayerScope>();
    assert(scope != null, 'No VideoPlayerScope found in context.');
    return scope!;
  }

  @override
  bool updateShouldNotify(VideoPlayerScope oldWidget) =>
      video != oldWidget.video ||
      upNext != oldWidget.upNext ||
      isPlaying != oldWidget.isPlaying ||
      onTogglePlay != oldWidget.onTogglePlay;
}

class VideoPlayerScreen extends StatefulWidget {
  const VideoPlayerScreen({
    super.key,
    required this.video,
    required this.upNext,
  });

  final VideoItem video;
  final List<VideoItem> upNext;

  @override
  State<VideoPlayerScreen> createState() => _VideoPlayerScreenState();
}

class _VideoPlayerScreenState extends State<VideoPlayerScreen> {
  bool _isPlaying = true;

  void _togglePlay() {
    setState(() => _isPlaying = !_isPlaying);
  }

  @override
  Widget build(BuildContext context) {
    Theme.of(context);
    return VideoPlayerScope(
      video: widget.video,
      upNext: widget.upNext,
      isPlaying: _isPlaying,
      onTogglePlay: _togglePlay,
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
                const VideoPlayerHeader(),
                Gap(18.h),
                const VideoPlayerViewport(),
                Gap(16.h),
                const VideoPlayerDetails(),
                Gap(22.h),
                const VideoUpNextList(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
