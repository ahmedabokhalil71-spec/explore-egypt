import 'package:explore_egypt/core/theme/app_colors.dart';
import 'package:explore_egypt/features/video/domain/entities/video_item.dart';
import 'package:explore_egypt/features/video/presentation/cubit/video_cubit.dart';
import 'package:explore_egypt/features/video/presentation/screens/video_player_screen.dart';
import 'package:explore_egypt/features/video/presentation/screens/youtube_player_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class VideoLibraryScreen extends StatelessWidget {
  const VideoLibraryScreen({super.key, this.initialFilterQuery});

  final String? initialFilterQuery;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => VideoCubit(),
      child: _VideoLibraryView(initialFilterQuery: initialFilterQuery),
    );
  }
}

class _VideoLibraryView extends StatelessWidget {
  const _VideoLibraryView({this.initialFilterQuery});

  final String? initialFilterQuery;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        title: Text(
          'مكتبة الفيديو',
          style: TextStyle(
            color: AppColors.textPrimary,
            fontSize: 18.sp,
            fontWeight: FontWeight.w700,
          ),
        ),
        centerTitle: true,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: AppColors.textPrimary),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: BlocBuilder<VideoCubit, VideoState>(
        builder: (context, state) {
          final cubit = context.read<VideoCubit>();
          final query = initialFilterQuery?.trim().toLowerCase();
          final allFiltered = state.filteredVideos;
          final list = (query == null || query.isEmpty)
              ? allFiltered
              : allFiltered
                  .where((v) =>
                      v.title.toLowerCase().contains(query) ||
                      v.description.toLowerCase().contains(query))
                  .toList();
          final featured = list.isNotEmpty ? list.first : state.featuredVideo;

          return SingleChildScrollView(
            padding: EdgeInsets.all(16.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      _CategoryChip(
                        label: 'الكل',
                        selected: state.selectedCategory == VideoCategory.all,
                        onTap: () => cubit.selectCategory(VideoCategory.all),
                      ),
                      SizedBox(width: 8.w),
                      _CategoryChip(
                        label: 'وثائقيات',
                        selected: state.selectedCategory ==
                            VideoCategory.documentaries,
                        onTap: () =>
                            cubit.selectCategory(VideoCategory.documentaries),
                      ),
                      SizedBox(width: 8.w),
                      _CategoryChip(
                        label: 'رحلات تاريخية',
                        selected: state.selectedCategory ==
                            VideoCategory.historicalTrips,
                        onTap: () => cubit
                            .selectCategory(VideoCategory.historicalTrips),
                      ),
                      SizedBox(width: 8.w),
                      _CategoryChip(
                        label: 'النيل',
                        selected: state.selectedCategory == VideoCategory.nile,
                        onTap: () => cubit.selectCategory(VideoCategory.nile),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 18.h),
                Text(
                  'الفيديو المميز',
                  style: TextStyle(
                    color: AppColors.textPrimary,
                    fontSize: 15.sp,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                SizedBox(height: 10.h),
                GestureDetector(
                  onTap: () => _openVideo(context, featured, state.videos),
                  child: Container(
                    decoration: BoxDecoration(
                      color: AppColors.surface,
                      borderRadius: BorderRadius.circular(18.r),
                      border: Border.all(color: AppColors.border),
                    ),
                    clipBehavior: Clip.antiAlias,
                    child: Stack(
                      children: [
                        Image.network(
                          featured.thumbnailUrl,
                          height: 185.h,
                          width: double.infinity,
                          fit: BoxFit.cover,
                          errorBuilder: (_, __, ___) => Container(
                            height: 185.h,
                            color: AppColors.surfaceElevated,
                          ),
                        ),
                        Positioned.fill(
                          child: Container(
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                begin: Alignment.topCenter,
                                end: Alignment.bottomCenter,
                                colors: [
                                  Colors.transparent,
                                  Colors.black.withValues(alpha: 0.85),
                                ],
                              ),
                            ),
                          ),
                        ),
                        Positioned.fill(
                          child: Center(
                            child: Container(
                              width: 52.w,
                              height: 52.w,
                              decoration: BoxDecoration(
                                color: AppColors.primary,
                                shape: BoxShape.circle,
                              ),
                              child: Icon(
                                Icons.play_arrow,
                                color: Colors.black,
                                size: 30.sp,
                              ),
                            ),
                          ),
                        ),
                        Positioned(
                          left: 14.w,
                          right: 14.w,
                          bottom: 14.h,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                featured.subtitle,
                                style: TextStyle(
                                  color: AppColors.primary,
                                  fontSize: 11.sp,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              SizedBox(height: 3.h),
                              Text(
                                featured.title,
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 16.sp,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBox(height: 20.h),
                Text(
                  'استكشف المزيد من الفيديو',
                  style: TextStyle(
                    color: AppColors.textPrimary,
                    fontSize: 15.sp,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                SizedBox(height: 10.h),
                ...list.map(
                  (video) => Padding(
                    padding: EdgeInsets.only(bottom: 12.h),
                    child: GestureDetector(
                      onTap: () => _openVideo(context, video, state.videos),
                      child: Container(
                        padding: EdgeInsets.all(10.w),
                        decoration: BoxDecoration(
                          color: AppColors.surface,
                          borderRadius: BorderRadius.circular(14.r),
                          border: Border.all(color: AppColors.border),
                        ),
                        child: Row(
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadius.circular(10.r),
                              child: Image.network(
                                video.thumbnailUrl,
                                width: 96.w,
                                height: 68.h,
                                fit: BoxFit.cover,
                                errorBuilder: (_, __, ___) => Container(
                                  width: 96.w,
                                  height: 68.h,
                                  color: AppColors.surfaceElevated,
                                ),
                              ),
                            ),
                            SizedBox(width: 12.w),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    video.categoryLabel,
                                    style: TextStyle(
                                      color: AppColors.primary,
                                      fontSize: 11.sp,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  SizedBox(height: 3.h),
                                  Text(
                                    video.title,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: TextStyle(
                                      color: AppColors.textPrimary,
                                      fontSize: 13.5.sp,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                  SizedBox(height: 3.h),
                                  Text(
                                    video.subtitle,
                                    style: TextStyle(
                                      color: AppColors.textSecondary,
                                      fontSize: 11.sp,
                                    ),
                                  ),
                                ],
                              ),
                            ),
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
            ),
          );
        },
      ),
    );
  }

  void _openVideo(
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
}

class _CategoryChip extends StatelessWidget {
  const _CategoryChip({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 7.h),
        decoration: BoxDecoration(
          color: selected ? AppColors.primary : AppColors.surface,
          borderRadius: BorderRadius.circular(20.r),
          border: Border.all(
            color: selected ? AppColors.primary : AppColors.border,
          ),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: selected ? Colors.black : AppColors.textSecondary,
            fontSize: 12.sp,
            fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
          ),
        ),
      ),
    );
  }
}
