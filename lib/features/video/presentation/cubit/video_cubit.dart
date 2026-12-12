import 'package:explore_egypt/features/video/domain/entities/video_item.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class VideoState {
  const VideoState({
    required this.selectedCategory,
    required this.videos,
    required this.isPlaying,
  });

  final VideoCategory selectedCategory;
  final List<VideoItem> videos;
  final bool isPlaying;

  List<VideoItem> get filteredVideos {
    if (selectedCategory == VideoCategory.all) return videos;
    return videos.where((v) => v.category == selectedCategory).toList();
  }

  VideoItem get featuredVideo => videos.first;

  VideoState copyWith({
    VideoCategory? selectedCategory,
    List<VideoItem>? videos,
    bool? isPlaying,
  }) {
    return VideoState(
      selectedCategory: selectedCategory ?? this.selectedCategory,
      videos: videos ?? this.videos,
      isPlaying: isPlaying ?? this.isPlaying,
    );
  }
}

class VideoCubit extends Cubit<VideoState> {
  VideoCubit()
      : super(
          const VideoState(
            selectedCategory: VideoCategory.all,
            isPlaying: false,
            videos: _initialVideos,
          ),
        );

  void selectCategory(VideoCategory category) {
    emit(state.copyWith(selectedCategory: category));
  }

  void togglePlay() {
    emit(state.copyWith(isPlaying: !state.isPlaying));
  }

  static const List<VideoItem> _initialVideos = [
    VideoItem(
      id: 'great_pyramid_secrets',
      title: 'أسرار الهرم الأكبر',
      subtitle: 'وثائقي • 12:45 دقيقة',
      description:
          'رحلة داخل ممرات هرم خوفو، واستكشاف أسرار البناء الفلكي ومحاذاة النجوم.',
      duration: '12:45',
      category: VideoCategory.documentaries,
      categoryLabel: 'وثائقي',
      thumbnailUrl:
          'https://images.unsplash.com/photo-1503177119275-0aa32b3a9368?auto=format&fit=crop&w=600&q=80',
      viewsCount: '245 ألف مشاهدة • منذ أسبوعين',
      guideName: 'استكشف مصر الرسمي',
    ),
    VideoItem(
      id: 'karnak_sunrise',
      title: 'معبد الكرنك عند الشروق',
      subtitle: 'الأقصر • 08:20 دقيقة',
      description:
          'جولة بصرية مذهلة بين الأعمدة العملاقة في معبد الكرنك مع شروق الشمس.',
      duration: '08:20',
      category: VideoCategory.historicalTrips,
      categoryLabel: 'رحلات تاريخية',
      thumbnailUrl:
          'https://images.unsplash.com/photo-1568322445389-f64ac2515020?auto=format&fit=crop&w=600&q=80',
      viewsCount: '128 ألف مشاهدة • منذ شهر',
      guideName: 'د. سليم حسن',
      isYoutube: true,
    ),
    VideoItem(
      id: 'nile_aswan',
      title: 'الإبحار في النيل بأسوان',
      subtitle: 'أسوان • 10:15 دقيقة',
      description:
          'تجربة هادئة على متن الفلوكة التقليدية بين جزر النيل الساحرة في أسوان.',
      duration: '10:15',
      category: VideoCategory.nile,
      categoryLabel: 'النيل',
      thumbnailUrl:
          'https://images.unsplash.com/photo-1539768942893-daf53e448371?auto=format&fit=crop&w=600&q=80',
      viewsCount: '94 ألف مشاهدة • منذ 3 أسابيع',
      guideName: 'رحالة النيل',
    ),
    VideoItem(
      id: 'grand_museum_tour',
      title: 'جولة المتحف المصري الكبير',
      subtitle: 'الجيزة • 15:30 دقيقة',
      description:
          'نظرة حصرية على قاعات العرض الرئيسية وكنوز الملك توت عنخ آمون.',
      duration: '15:30',
      category: VideoCategory.documentaries,
      categoryLabel: 'وثائقي',
      thumbnailUrl:
          'https://images.unsplash.com/photo-1572252009286-268acec5ca0a?auto=format&fit=crop&w=600&q=80',
      viewsCount: '310 ألف مشاهدة • منذ 5 أيام',
      guideName: 'استكشف مصر الرسمي',
      isYoutube: true,
    ),
  ];
}
