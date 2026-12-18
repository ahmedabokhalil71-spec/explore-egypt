// ignore_for_file: deprecated_member_use

import 'package:explore_egypt/core/theme/app_colors.dart';
import 'package:explore_egypt/features/video/domain/entities/video_item.dart';
import 'package:explore_egypt/features/video/presentation/cubit/video_cubit.dart';
import 'package:explore_egypt/features/video/presentation/screens/video_player_screen.dart';
import 'package:explore_egypt/features/video/presentation/screens/youtube_player_screen.dart';
import 'package:explore_egypt/features/video/presentation/widget/video_library_body.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class VideoLibraryScope extends InheritedWidget {
  const VideoLibraryScope({
    super.key,
    required this.initialFilterQuery,
    required super.child,
  });

  final String? initialFilterQuery;

  static VideoLibraryScope of(BuildContext context) {
    final scope =
        context.dependOnInheritedWidgetOfExactType<VideoLibraryScope>();
    assert(scope != null, 'No VideoLibraryScope found in context.');
    return scope!;
  }

  List<VideoItem> filteredVideos(VideoState state) {
    final query = initialFilterQuery?.trim().toLowerCase();
    final allFiltered = state.filteredVideos;
    if (query == null || query.isEmpty) {
      return allFiltered;
    }
    return allFiltered
        .where(
          (v) =>
              v.title.toLowerCase().contains(query) ||
              v.description.toLowerCase().contains(query),
        )
        .toList();
  }

  VideoItem featuredVideo(VideoState state) {
    final list = filteredVideos(state);
    return list.isNotEmpty ? list.first : state.featuredVideo;
  }

  void openVideo(
    BuildContext context,
    VideoItem video,
    List<VideoItem> allVideos,
  ) {
    final related = allVideos.where((v) => v.id != video.id).toList();
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => video.isYoutube
            ? YoutubePlayerScreen(video: video, relatedVideos: related)
            : VideoPlayerScreen(video: video, upNext: related),
      ),
    );
  }

  @override
  bool updateShouldNotify(VideoLibraryScope oldWidget) =>
      initialFilterQuery != oldWidget.initialFilterQuery;
}

class VideoLibraryScreen extends StatelessWidget {
  const VideoLibraryScreen({super.key, this.initialFilterQuery});

  final String? initialFilterQuery;

  @override
  Widget build(BuildContext context) {
    Theme.of(context);
    return BlocProvider(
      create: (_) => VideoCubit(),
      child: VideoLibraryScope(
        initialFilterQuery: initialFilterQuery,
        child: Scaffold(
          backgroundColor: AppColors.background,
          body: const SafeArea(
            child: VideoLibraryBody(),
          ),
        ),
      ),
    );
  }
}
