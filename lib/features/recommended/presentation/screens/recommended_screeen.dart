import 'package:explore_egypt/core/theme/app_colors.dart';
import 'package:explore_egypt/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

enum SearchSortOption { topRated, nearest, name }

class SearchDestinationResult {
  final String id;
  final String Function(AppLocalizations l10n) titleBuilder;
  final String Function(AppLocalizations l10n) cityBuilder;
  final String Function(AppLocalizations l10n) categoryLabelBuilder;
  final String rating;
  final String imageUrl;

  const SearchDestinationResult({
    required this.id,
    required this.titleBuilder,
    required this.cityBuilder,
    required this.categoryLabelBuilder,
    required this.rating,
    required this.imageUrl,
  });
}

class SearchResultsView extends StatefulWidget {
  final String? query;
  final String? categoryQuery;
  final VoidCallback? onBack;
  final ValueChanged<SearchDestinationResult>? onDestinationTap;
  final VoidCallback? onFilterTap;

  const SearchResultsView({
    super.key,
    this.query,
    this.categoryQuery,
    this.onBack,
    this.onDestinationTap,
    this.onFilterTap,
  });

  @override
  State<SearchResultsView> createState() => _SearchResultsViewState();
}

class _SearchResultsViewState extends State<SearchResultsView> {
  SearchSortOption _sortOption = SearchSortOption.topRated;
  bool _showEmptyState = false;

  final List<SearchDestinationResult> _results = [
    SearchDestinationResult(
      id: 'karnak',
      titleBuilder: (l10n) => l10n.destKarnakTitle,
      cityBuilder: (l10n) => l10n.luxor,
      categoryLabelBuilder: (l10n) => l10n.categoryHistoricalSites,
      rating: '4.9',
      imageUrl: 'https://images.unsplash.com/photo-1568322445389-f64ac2515020?auto=format&fit=crop&w=800&q=80',
    ),
    SearchDestinationResult(
      id: 'nile_felucca',
      titleBuilder: (l10n) => l10n.popularTripTitle,
      cityBuilder: (l10n) => l10n.searchResultAswan,
      categoryLabelBuilder: (l10n) => l10n.categoryAdventures,
      rating: '4.9',
      imageUrl: 'https://images.unsplash.com/photo-1501785888041-af3ef285b470?auto=format&fit=crop&w=800&q=80',
    ),
    SearchDestinationResult(
      id: 'abu_simbel',
      titleBuilder: (l10n) => l10n.searchResultAbuSimbel,
      cityBuilder: (l10n) => l10n.searchResultAswan,
      categoryLabelBuilder: (l10n) => l10n.categoryHistoricalSites,
      rating: '4.8',
      imageUrl: 'https://images.unsplash.com/photo-1539768942893-daf53e448371?auto=format&fit=crop&w=800&q=80',
    ),
  ];

  List<SearchDestinationResult> _sortedResults(AppLocalizations l10n) {
    final list = List<SearchDestinationResult>.from(_results);
    if (_sortOption == SearchSortOption.topRated) {
      list.sort(
        (a, b) => (double.tryParse(b.rating) ?? 0).compareTo(
          double.tryParse(a.rating) ?? 0,
        ),
      );
    } else if (_sortOption == SearchSortOption.name) {
      list.sort((a, b) => a.titleBuilder(l10n).compareTo(b.titleBuilder(l10n)));
    }
    return list;
  }

  String _sortChipLabel(AppLocalizations l10n) {
    switch (_sortOption) {
      case SearchSortOption.topRated:
        return l10n.sortTopRated;
      case SearchSortOption.nearest:
        return l10n.sortNearest;
      case SearchSortOption.name:
        return l10n.sortName;
    }
  }

  void _cycleSortOption() {
    setState(() {
      final values = SearchSortOption.values;
      _sortOption = values[(_sortOption.index + 1) % values.length];
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    if (l10n == null) return const SizedBox.shrink();

    final textTheme = Theme.of(context).textTheme;
    final sortedItems = _sortedResults(l10n);
    final searchQuery = widget.query ?? l10n.luxor;
    final items = _showEmptyState
        ? <SearchDestinationResult>[]
        : widget.categoryQuery == null
        ? sortedItems
        : sortedItems
              .where(
                (item) =>
                    item.categoryLabelBuilder(l10n) == widget.categoryQuery,
              )
              .toList();

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 16.h),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          l10n.searchResultsFor(searchQuery),
                          style: textTheme.headlineSmall?.copyWith(
                            color: AppColors.textPrimary,
                            fontSize: 22.sp,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 4.h),
                        Text(
                          l10n.foundDestinationsCount(items.length),
                          style: TextStyle(
                            color: AppColors.textSecondary,
                            fontSize: 12.sp,
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(width: 12.w),
                  GestureDetector(
                    onTap:
                        widget.onBack ?? () => Navigator.of(context).maybePop(),
                    child: Container(
                      width: 36.r,
                      height: 36.r,
                      decoration: BoxDecoration(
                        color: AppColors.surfaceElevated,
                        shape: BoxShape.circle,
                        border: Border.all(color: AppColors.border),
                      ),
                      child: Icon(
                        Icons.arrow_forward,
                        color: AppColors.textPrimary,
                        size: 18.sp,
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 14.h),
              Row(
                children: [
                  _ActionChipButton(
                    icon: Icons.tune_rounded,
                    label: l10n.filterButton,
                    isActive: false,
                    onTap: widget.onFilterTap ?? () {},
                  ),
                  SizedBox(width: 10.w),
                  _ActionChipButton(
                    icon: Icons.star_outline_rounded,
                    label: _sortChipLabel(l10n),
                    isActive: _sortOption == SearchSortOption.topRated,
                    onTap: _cycleSortOption,
                  ),
                  const Spacer(),
                  GestureDetector(
                    onTap: () {
                      setState(() {
                        _showEmptyState = !_showEmptyState;
                      });
                    },
                    child: Text(
                      l10n.emptyStateToggle,
                      style: TextStyle(
                        color: _showEmptyState
                            ? AppColors.primary
                            : AppColors.textSecondary,
                        fontSize: 11.sp,
                        fontWeight: _showEmptyState
                            ? FontWeight.bold
                            : FontWeight.normal,
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 16.h),
              Expanded(
                child: items.isEmpty
                    ? Center(
                        child: Text(
                          l10n.noDestinationsFound,
                          style: TextStyle(
                            color: AppColors.textSecondary,
                            fontSize: 13.sp,
                          ),
                        ),
                      )
                    : ListView.separated(
                        physics: const BouncingScrollPhysics(),
                        itemCount: items.length,
                        separatorBuilder: (_, __) => SizedBox(height: 14.h),
                        itemBuilder: (context, index) {
                          final item = items[index];
                          return _SearchResultCard(
                            title: item.titleBuilder(l10n),
                            subtitle:
                                '${item.cityBuilder(l10n)} • ${item.categoryLabelBuilder(l10n)}',
                            rating: item.rating,
                            imageUrl: item.imageUrl,
                            onTap: () => widget.onDestinationTap?.call(item),
                          );
                        },
                      ),
              ),
              SizedBox(height: 12.h),
            ],
          ),
        ),
      ),
    );
  }
}

class _ActionChipButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool isActive;
  final VoidCallback onTap;

  const _ActionChipButton({
    required this.icon,
    required this.label,
    required this.isActive,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 7.h),
        decoration: BoxDecoration(
          color: isActive
              ? AppColors.primary.withValues(alpha: 0.14)
              : AppColors.surface,
          borderRadius: BorderRadius.circular(18.r),
          border: Border.all(
            color: isActive ? AppColors.primary : AppColors.border,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              size: 14.sp,
              color: isActive ? AppColors.primary : AppColors.textSecondary,
            ),
            SizedBox(width: 6.w),
            Text(
              label,
              style: TextStyle(
                color: isActive ? AppColors.primary : AppColors.textSecondary,
                fontSize: 11.sp,
                fontWeight: isActive ? FontWeight.bold : FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SearchResultCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final String rating;
  final String imageUrl;
  final VoidCallback onTap;

  const _SearchResultCard({
    required this.title,
    required this.subtitle,
    required this.rating,
    required this.imageUrl,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 162.h,
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(18.r),
          border: Border.all(color: AppColors.border),
        ),
        clipBehavior: Clip.antiAlias,
        child: Stack(
          fit: StackFit.expand,
          children: [
            Image.network(
              imageUrl,
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) => Container(
                color: AppColors.surfaceElevated,
                child: Icon(
                  Icons.image_not_supported_outlined,
                  color: AppColors.primary,
                  size: 32.sp,
                ),
              ),
            ),
            Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    AppColors.background.withValues(alpha: 0.1),
                    AppColors.background.withValues(alpha: 0.88),
                  ],
                ),
              ),
            ),
            Positioned(
              top: 12.h,
              right: 12.w,
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
                decoration: BoxDecoration(
                  color: AppColors.background.withValues(alpha: 0.85),
                  borderRadius: BorderRadius.circular(10.r),
                  border: Border.all(
                    color: AppColors.primary.withValues(alpha: 0.45),
                  ),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      rating,
                      style: TextStyle(
                        color: AppColors.primaryLight,
                        fontSize: 11.sp,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(width: 3.w),
                    Icon(
                      Icons.star_rounded,
                      color: AppColors.primary,
                      size: 13.sp,
                    ),
                  ],
                ),
              ),
            ),
            Positioned(
              left: 14.w,
              right: 14.w,
              bottom: 12.h,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Icon(
                    Icons.chevron_left_rounded,
                    color: AppColors.textPrimary,
                    size: 20.sp,
                  ),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          title,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            color: AppColors.textPrimary,
                            fontSize: 15.sp,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 2.h),
                        Text(
                          subtitle,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            color: AppColors.textSecondary,
                            fontSize: 11.sp,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class DestinationDetailsView extends StatelessWidget {
  final String title;
  final String subtitle;
  final String rating;
  final String imageUrl;

  const DestinationDetailsView({
    super.key,
    required this.title,
    required this.subtitle,
    required this.rating,
    required this.imageUrl,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        foregroundColor: AppColors.textPrimary,
        elevation: 0,
        title: Text(l10n.destinationDetailsTitle),
        leading: IconButton(
          tooltip: l10n.backButton,
          onPressed: () => Navigator.of(context).maybePop(),
          icon: const Icon(Icons.arrow_back),
        ),
      ),
      body: ListView(
        padding: EdgeInsets.all(20.r),
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(18.r),
            child: Image.network(
              imageUrl,
              height: 220.h,
              width: double.infinity,
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) => Container(
                height: 220.h,
                color: AppColors.surfaceElevated,
                child: Icon(
                  Icons.image_not_supported_outlined,
                  color: AppColors.primary,
                  size: 36.sp,
                ),
              ),
            ),
          ),
          SizedBox(height: 18.h),
          Text(
            title,
            style: textTheme.headlineSmall?.copyWith(
              color: AppColors.textPrimary,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 8.h),
          Text(
            subtitle,
            style: TextStyle(color: AppColors.textSecondary, fontSize: 13.sp),
          ),
          SizedBox(height: 16.h),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 12.h),
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(14.r),
              border: Border.all(color: AppColors.border),
            ),
            child: Row(
              children: [
                Icon(Icons.star_rounded, color: AppColors.primary, size: 20.sp),
                SizedBox(width: 8.w),
                Text(
                  '${l10n.ratingLabel}: $rating',
                  style: TextStyle(
                    color: AppColors.primaryLight,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
