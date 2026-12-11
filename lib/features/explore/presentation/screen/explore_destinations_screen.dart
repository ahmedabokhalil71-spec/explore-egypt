import 'package:explore_egypt/core/theme/app_colors.dart';
import 'package:explore_egypt/features/details/presentation/screens/destination_details_screen.dart';
import 'package:explore_egypt/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

enum DestinationCategory { all, history, beaches, museums, nature }

class DestinationItem {
  final String id;
  final String Function(AppLocalizations l10n) titleBuilder;
  final String Function(AppLocalizations l10n) locationBuilder;
  final String rating;
  final String imageUrl;
  final DestinationCategory category;

  const DestinationItem({
    required this.id,
    required this.titleBuilder,
    required this.locationBuilder,
    required this.rating,
    required this.imageUrl,
    required this.category,
  });
}

class ExploreDestinationsView extends StatefulWidget {
  final bool showBottomBar;

  const ExploreDestinationsView({super.key, this.showBottomBar = true});

  @override
  State<ExploreDestinationsView> createState() =>
      _ExploreDestinationsViewState();
}

class _ExploreDestinationsViewState extends State<ExploreDestinationsView> {
  final TextEditingController _searchController = TextEditingController();
  int _selectedCategoryIndex = 0;
  int _currentBottomNavIndex = 1;

  final List<DestinationCategory> _categories = const [
    DestinationCategory.all,
    DestinationCategory.history,
    DestinationCategory.beaches,
    DestinationCategory.museums,
    DestinationCategory.nature,
  ];

  final List<DestinationItem> _destinations = [
    DestinationItem(
      id: 'karnak',
      titleBuilder: (l10n) => l10n.destKarnakTitle,
      locationBuilder: (l10n) => l10n.destKarnakLocation,
      rating: '4.9',
      imageUrl: 'https://images.unsplash.com/photo-1568322445389-f64ac2515020?auto=format&fit=crop&w=800&q=80',
      category: DestinationCategory.history,
    ),
    DestinationItem(
      id: 'sharm',
      titleBuilder: (l10n) => l10n.destSharmTitle,
      locationBuilder: (l10n) => l10n.destSharmLocation,
      rating: '4.8',
      imageUrl: 'https://images.unsplash.com/photo-1544551763-46a013bb70d5?auto=format&fit=crop&w=800&q=80',
      category: DestinationCategory.beaches,
    ),
    DestinationItem(
      id: 'gem',
      titleBuilder: (l10n) => l10n.destGemTitle,
      locationBuilder: (l10n) => l10n.destGemLocation,
      rating: '4.9',
      imageUrl: 'https://images.unsplash.com/photo-1572252009286-268acec5ca0a?auto=format&fit=crop&w=800&q=80',
      category: DestinationCategory.museums,
    ),
  ];

  String _categoryLabel(AppLocalizations l10n, DestinationCategory category) {
    switch (category) {
      case DestinationCategory.all:
        return l10n.categoryAll;
      case DestinationCategory.history:
        return l10n.categoryHistory;
      case DestinationCategory.beaches:
        return l10n.categoryBeaches;
      case DestinationCategory.museums:
        return l10n.categoryMuseums;
      case DestinationCategory.nature:
        return l10n.categoryNature;
    }
  }

  void _openDestination(DestinationItem destination, AppLocalizations l10n) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => destination.id == 'karnak'
            ? const KarnakDetailsScreen()
            : DestinationDetailsScreen(
                destinationId: destination.id,
                title: destination.titleBuilder(l10n),
                location: destination.locationBuilder(l10n),
                category: _categoryLabel(l10n, destination.category),
                rating: destination.rating,
                imageUrl: destination.imageUrl,
              ),
      ),
    );
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    if (l10n == null) return const SizedBox.shrink();

    final textTheme = Theme.of(context).textTheme;
    final selectedCategory = _categories[_selectedCategoryIndex];
    final query = _searchController.text.trim().toLowerCase();

    final filteredDestinations = _destinations.where((item) {
      final matchesCategory =
          selectedCategory == DestinationCategory.all ||
          item.category == selectedCategory;
      final title = item.titleBuilder(l10n).toLowerCase();
      final location = item.locationBuilder(l10n).toLowerCase();
      final matchesQuery =
          query.isEmpty || title.contains(query) || location.contains(query);
      return matchesCategory && matchesQuery;
    }).toList();

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 16.h),
              Text(
                l10n.exploreTitle,
                style: textTheme.headlineSmall?.copyWith(
                  color: AppColors.textPrimary,
                  fontSize: 22.sp,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 16.h),
              _buildSearchBar(l10n),
              SizedBox(height: 16.h),
              _buildCategoryFilterList(l10n),
              SizedBox(height: 20.h),
              Expanded(
                child: filteredDestinations.isEmpty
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
                        itemCount: filteredDestinations.length,
                        separatorBuilder: (_, __) => SizedBox(height: 16.h),
                        itemBuilder: (context, index) {
                          final destination = filteredDestinations[index];
                          return _DestinationCard(
                            title: destination.titleBuilder(l10n),
                            location: destination.locationBuilder(l10n),
                            rating: destination.rating,
                            imageUrl: destination.imageUrl,
                            onTap: () => _openDestination(destination, l10n),
                          );
                        },
                      ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: widget.showBottomBar
          ? _buildBottomNavigationBar(l10n)
          : null,
    );
  }

  Widget _buildSearchBar(AppLocalizations l10n) {
    return Container(
      height: 48.h,
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(14.r),
        border: Border.all(color: AppColors.border),
      ),
      child: TextField(
        controller: _searchController,
        onChanged: (_) => setState(() {}),
        style: TextStyle(color: AppColors.textPrimary, fontSize: 13.sp),
        decoration: InputDecoration(
          hintText: l10n.searchHint,
          hintStyle: TextStyle(color: AppColors.textSecondary, fontSize: 12.sp),
          prefixIcon: Icon(
            Icons.search,
            color: AppColors.textSecondary,
            size: 19.sp,
          ),
          border: InputBorder.none,
          contentPadding: EdgeInsets.symmetric(vertical: 13.h),
        ),
      ),
    );
  }

  Widget _buildCategoryFilterList(AppLocalizations l10n) {
    return SizedBox(
      height: 36.h,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        itemCount: _categories.length,
        separatorBuilder: (_, __) => SizedBox(width: 10.w),
        itemBuilder: (context, index) {
          final isSelected = _selectedCategoryIndex == index;
          return GestureDetector(
            onTap: () {
              setState(() {
                _selectedCategoryIndex = index;
              });
            },
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              padding: EdgeInsets.symmetric(horizontal: 18.w),
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: isSelected ? AppColors.primary : AppColors.surface,
                borderRadius: BorderRadius.circular(20.r),
                border: Border.all(
                  color: isSelected ? AppColors.primary : AppColors.border,
                ),
              ),
              child: Text(
                _categoryLabel(l10n, _categories[index]),
                style: TextStyle(
                  color: isSelected
                      ? AppColors.background
                      : AppColors.textSecondary,
                  fontSize: 12.sp,
                  fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildBottomNavigationBar(AppLocalizations l10n) {
    return Container(
      decoration: const BoxDecoration(
        color: AppColors.surface,
        border: Border(top: BorderSide(color: AppColors.border)),
      ),
      child: BottomNavigationBar(
        currentIndex: _currentBottomNavIndex,
        onTap: (index) {
          setState(() {
            _currentBottomNavIndex = index;
          });
        },
        backgroundColor: Colors.transparent,
        elevation: 0,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: AppColors.primary,
        unselectedItemColor: AppColors.textSecondary,
        selectedFontSize: 11.sp,
        unselectedFontSize: 10.sp,
        items: [
          BottomNavigationBarItem(
            icon: const Icon(Icons.home_outlined),
            activeIcon: const Icon(Icons.home_rounded),
            label: l10n.navHome,
          ),
          BottomNavigationBarItem(
            icon: const Icon(Icons.explore_outlined),
            activeIcon: const Icon(Icons.explore),
            label: l10n.navExplore,
          ),
          BottomNavigationBarItem(
            icon: const Icon(Icons.map_outlined),
            activeIcon: const Icon(Icons.map),
            label: l10n.navMap,
          ),
          BottomNavigationBarItem(
            icon: const Icon(Icons.person_outline),
            activeIcon: const Icon(Icons.person),
            label: l10n.navProfile,
          ),
        ],
      ),
    );
  }
}

class _DestinationCard extends StatelessWidget {
  final String title;
  final String location;
  final String rating;
  final String imageUrl;
  final VoidCallback onTap;

  const _DestinationCard({
    required this.title,
    required this.location,
    required this.rating,
    required this.imageUrl,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(18.r),
          border: Border.all(color: AppColors.border),
        ),
        clipBehavior: Clip.antiAlias,
        child: Column(
          children: [
            Stack(
              children: [
                Image.network(
                  imageUrl,
                  height: 155.h,
                  width: double.infinity,
                  fit: BoxFit.cover,
                  loadingBuilder: (context, child, progress) {
                    if (progress == null) return child;
                    return SizedBox(
                      height: 155.h,
                      child: const Center(
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: AppColors.primary,
                        ),
                      ),
                    );
                  },
                  errorBuilder: (_, __, ___) => Container(
                    height: 155.h,
                    color: AppColors.surfaceElevated,
                    child: Icon(
                      Icons.image_not_supported_outlined,
                      color: AppColors.primary,
                      size: 36.sp,
                    ),
                  ),
                ),
                Positioned(
                  top: 12.h,
                  right: 12.w,
                  child: Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: 10.w,
                      vertical: 5.h,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.background.withValues(alpha: 0.85),
                      borderRadius: BorderRadius.circular(12.r),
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
                        SizedBox(width: 4.w),
                        Icon(
                          Icons.star_rounded,
                          color: AppColors.primary,
                          size: 14.sp,
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 12.h),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          title,
                          style: TextStyle(
                            color: AppColors.textPrimary,
                            fontSize: 15.sp,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 4.h),
                        Row(
                          children: [
                            Icon(
                              Icons.location_on_outlined,
                              color: AppColors.primary,
                              size: 14.sp,
                            ),
                            SizedBox(width: 4.w),
                            Expanded(
                              child: Text(
                                location,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  color: AppColors.textSecondary,
                                  fontSize: 11.sp,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  SizedBox(width: 8.w),
                  Container(
                    width: 34.r,
                    height: 34.r,
                    decoration: BoxDecoration(
                      color: AppColors.surfaceElevated,
                      borderRadius: BorderRadius.circular(10.r),
                      border: Border.all(color: AppColors.border),
                    ),
                    child: Icon(
                      Icons.arrow_forward_ios_rounded,
                      color: AppColors.textSecondary,
                      size: 13.sp,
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
