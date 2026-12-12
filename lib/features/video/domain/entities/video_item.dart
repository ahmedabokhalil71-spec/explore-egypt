enum VideoCategory { all, documentaries, historicalTrips, nile }

class VideoItem {
  const VideoItem({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.description,
    required this.duration,
    required this.category,
    required this.categoryLabel,
    required this.thumbnailUrl,
    required this.viewsCount,
    required this.guideName,
    this.isYoutube = false,
  });

  final String id;
  final String title;
  final String subtitle;
  final String description;
  final String duration;
  final VideoCategory category;
  final String categoryLabel;
  final String thumbnailUrl;
  final String viewsCount;
  final String guideName;
  final bool isYoutube;
}
