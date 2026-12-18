import 'package:explore_egypt/core/theme/app_colors.dart';

import 'package:explore_egypt/features/categories/presentation/screens/categories_screen.dart';
import 'package:explore_egypt/features/details/presentation/screens/destination_details_screen.dart';
import 'package:explore_egypt/features/favorites/presentation/screens/favorites_screen.dart';
import 'package:explore_egypt/features/map/presentation/screens/map_screen.dart';
import 'package:explore_egypt/features/notifaction/presentation/screens/notifaction.dart';
import 'package:explore_egypt/features/profile/presentation/screens/profile_screen.dart';
import 'package:explore_egypt/features/recommended/presentation/screens/recommended_screeen.dart';
import 'package:explore_egypt/features/video/presentation/screens/video_library_screen.dart';
import 'package:explore_egypt/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _searchController = TextEditingController();
  int _selectedNavIndex = 0;

  final List<_CategoryItem> _categories = const [
    _CategoryItem(icon: Icons.account_balance_outlined),
    _CategoryItem(icon: Icons.beach_access_outlined),
    _CategoryItem(icon: Icons.museum_outlined),
    _CategoryItem(icon: Icons.terrain_outlined),
  ];

  final List<_PlaceItem> _recommendedPlaces = const [
    _PlaceItem(
      rating: '4.9',
      imageUrl: 'https://images.unsplash.com/photo-1568322445389-f64ac2515020?auto=format&fit=crop&w=800&q=80',
    ),
    _PlaceItem(
      rating: '4.8',
      imageUrl: 'https://images.unsplash.com/photo-1572252009286-268f99a37406?auto=format&fit=crop&w=800&q=80',
    ),
  ];

  final List<_ExploreDestinationItem> _exploreDestinations = const [
    _ExploreDestinationItem(
      id: 'karnak',
      titleBuilder: _karnakTitle,
      locationBuilder: _karnakLocation,
      rating: '4.9',
      category: _HomeDestinationCategory.history,
      imageUrl: 'https://images.unsplash.com/photo-1568322445389-f64ac2515020?auto=format&fit=crop&w=800&q=80',
    ),
    _ExploreDestinationItem(
      id: 'sharm',
      titleBuilder: _sharmTitle,
      locationBuilder: _sharmLocation,
      rating: '4.8',
      category: _HomeDestinationCategory.beaches,
      imageUrl: 'https://images.unsplash.com/photo-1544551763-46a013bb70d5?auto=format&fit=crop&w=800&q=80',
    ),
    _ExploreDestinationItem(
      id: 'gem',
      titleBuilder: _gemTitle,
      locationBuilder: _gemLocation,
      rating: '4.9',
      category: _HomeDestinationCategory.museums,
      imageUrl: 'https://images.unsplash.com/photo-1572252009286-268f99a37406?auto=format&fit=crop&w=800&q=80',
    ),
  ];

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _openCategories(BuildContext context) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => CategoriesView(
          showBottomBar: false,
          onCategoryTap: (categoryType) {
            final l10n = AppLocalizations.of(context)!;
            final categoryLabel = switch (categoryType) {
              ExperienceCategoryType.historical => l10n.categoryHistoricalSites,
              ExperienceCategoryType.beaches => l10n.categoryBeaches,
              ExperienceCategoryType.museums => l10n.categoryMuseums,
              ExperienceCategoryType.nature => l10n.categoryNature,
              ExperienceCategoryType.adventures => l10n.categoryAdventures,
              ExperienceCategoryType.cities => l10n.categoryCities,
            };
            Navigator.of(context).push(
              MaterialPageRoute<void>(
                builder: (_) => SearchResultsView(
                  query: categoryLabel,
                  categoryQuery: categoryLabel,
                  onBack: () => Navigator.of(context).maybePop(),
                  onDestinationTap: (item) => _openDestinationDetails(
                    context,
                    item.titleBuilder(AppLocalizations.of(context)!),
                    '${item.cityBuilder(AppLocalizations.of(context)!)} • ${item.categoryLabelBuilder(AppLocalizations.of(context)!)}',
                    item.rating,
                    item.imageUrl,
                    destinationId: item.id,
                    location: item.cityBuilder(AppLocalizations.of(context)!),
                    category: item.categoryLabelBuilder(
                      AppLocalizations.of(context)!,
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  void _openRecommended(BuildContext context) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) {
          final l10n = AppLocalizations.of(context)!;
          return SearchResultsView(
            query: l10n.recommended,
            onBack: () => Navigator.of(context).maybePop(),
            onDestinationTap: (item) => _openDestinationDetails(
              context,
              item.titleBuilder(l10n),
              '${item.cityBuilder(l10n)} • ${item.categoryLabelBuilder(l10n)}',
              item.rating,
              item.imageUrl,
              destinationId: item.id,
              location: item.cityBuilder(l10n),
              category: item.categoryLabelBuilder(l10n),
            ),
          );
        },
      ),
    );
  }

  void _openNotifications() {
    Navigator.of(context).push(
      MaterialPageRoute<void>(builder: (_) => const NotificationsScreen()),
    );
  }

  void _openFavorites() {
    Navigator.of(context)
        .push(MaterialPageRoute<void>(builder: (_) => const FavoritesScreen()));
  }

  void _openDestinationDetails(
    BuildContext context,
    String title,
    String subtitle,
    String rating,
    String imageUrl, {
    String? destinationId,
    String? location,
    String? category,
  }) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => destinationId == 'karnak'
            ? const KarnakDetailsScreen()
            : DestinationDetailsScreen(
                destinationId: destinationId ?? 'egypt',
                title: title,
                location: location ?? subtitle,
                category: category,
                rating: rating,
                imageUrl: imageUrl,
              ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(child: _buildCurrentBody(textTheme, l10n)),
      bottomNavigationBar: _buildBottomNavBar(l10n),
    );
  }

  Widget _buildCurrentBody(TextTheme textTheme, AppLocalizations l10n) {
    switch (_selectedNavIndex) {
      case 0:
        return _buildHomeBody(textTheme, l10n);
      case 1:
        return _ExploreTabBody(
          destinations: _exploreDestinations,
          onDestinationTap: (item) => _openDestinationDetails(
            context,
            item.titleBuilder(l10n),
            item.locationBuilder(l10n),
            item.rating,
            item.imageUrl,
            destinationId: item.id,
            location: item.locationBuilder(l10n),
            category: switch (item.category) {
              _HomeDestinationCategory.history => l10n.categoryHistory,
              _HomeDestinationCategory.beaches => l10n.categoryBeaches,
              _HomeDestinationCategory.museums => l10n.categoryMuseums,
              _HomeDestinationCategory.nature => l10n.categoryNature,
            },
          ),
          onSelectCategoryFromHome: (categoryTitle) {
            setState(() {
              _searchController.text = categoryTitle;
              _selectedNavIndex = 0;
            });
          },
        );
      case 2:
        return const MapScreen();
      case 3:
        return SettingsView(
          onBack: () => setState(() => _selectedNavIndex = 0),
          onItemTap: (type) {
            if (type == SettingsSectionType.languageAndAppearance) {
              Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => const LanguageAppearanceSettingsView(),
                ),
              );
              return;
            }

            ScaffoldMessenger.of(context)
                .showSnackBar(SnackBar(content: Text(l10n.settingsTitle)));
          },
          onLogout: () => setState(() => _selectedNavIndex = 0),
        );
      default:
        return _buildHomeBody(textTheme, l10n);
    }
  }

  Widget _buildPlaceholderBody(String title) {
    return Center(
      child: Text(
        title,
        style: TextStyle(
          color: AppColors.textSecondary,
          fontSize: 16.sp,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }

  Widget _buildHomeBody(TextTheme textTheme, AppLocalizations l10n) {
    return SingleChildScrollView(
      padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 14.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildHeader(textTheme, l10n),
          SizedBox(height: 18.h),
          _buildSearchRow(textTheme, l10n),
          SizedBox(height: 24.h),
          _buildSectionHeader(
            title: l10n.featured,
            actionText: l10n.editorsPick,
            onActionTap: () {
              Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => SearchResultsView(
                    query: l10n.editorsPick,
                    onDestinationTap: (item) => _openDestinationDetails(
                      context,
                      item.titleBuilder(l10n),
                      '${item.cityBuilder(l10n)} • ${item.categoryLabelBuilder(l10n)}',
                      item.rating,
                      item.imageUrl,
                      destinationId: item.id,
                    ),
                  ),
                ),
              );
            },
            textTheme: textTheme,
            isGoldAction: true,
          ),
          SizedBox(height: 12.h),
          _buildFeaturedCard(textTheme, l10n),
          SizedBox(height: 24.h),
          _buildSectionHeader(
            title: l10n.categories,
            actionText: l10n.seeAll,
            onActionTap: () => _openCategories(context),
            textTheme: textTheme,
            titleOnTap: () => _openCategories(context),
          ),
          SizedBox(height: 12.h),
          _buildCategoriesRow(textTheme, l10n),
          SizedBox(height: 24.h),
          _buildSectionHeader(
            title: l10n.recommended,
            actionText: l10n.viewAll,
            onActionTap: () => _openRecommended(context),
            textTheme: textTheme,
            titleOnTap: () => _openRecommended(context),
          ),
          SizedBox(height: 12.h),
          _buildRecommendedGrid(textTheme, l10n),
          SizedBox(height: 24.h),
          _buildSectionHeader(
            title: l10n.popularTrips,
            actionText: '',
            onActionTap: null,
            textTheme: textTheme,
          ),
          SizedBox(height: 12.h),
          _buildPopularTripCard(textTheme, l10n),
          SizedBox(height: 20.h),
        ],
      ),
    );
  }

  Widget _buildHeader(TextTheme textTheme, AppLocalizations l10n) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                l10n.goodMorning,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: textTheme.labelSmall?.copyWith(
                  color: AppColors.primaryLight,
                  fontSize: 10.sp,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 1.4,
                ),
              ),
              SizedBox(height: 2.h),
              Text(
                'Ahmed Abo khalil',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: textTheme.headlineSmall?.copyWith(
                  color: AppColors.textPrimary,
                  fontSize: 22.sp,
                  fontWeight: FontWeight.bold,
                  fontFamily: 'Serif',
                ),
              ),
            ],
          ),
        ),
        SizedBox(width: 12.w),
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            _buildHeaderActionButton(
              icon: Icons.play_circle_outline_rounded,
              tooltip: 'مكتبة الفيديو',
              onPressed: () {
                Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => const VideoLibraryScreen(),
                  ),
                );
              },
            ),
            SizedBox(width: 8.w),
            _buildHeaderActionButton(
              icon: Icons.notifications_none_rounded,
              tooltip: l10n.settingsNotifications,
              onPressed: _openNotifications,
              showBadge: true,
            ),
            SizedBox(width: 8.w),
            _buildHeaderActionButton(
              icon: Icons.favorite_border_rounded,
              tooltip: l10n.favoriteButton,
              onPressed: _openFavorites,
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildHeaderActionButton({
    required IconData icon,
    required String tooltip,
    required VoidCallback onPressed,
    bool showBadge = false,
  }) {
    return Container(
      width: 40.r,
      height: 40.r,
      decoration: BoxDecoration(
        color: AppColors.surface,
        shape: BoxShape.circle,
        border: Border.all(color: AppColors.border),
      ),
      child: IconButton(
        tooltip: tooltip,
        onPressed: onPressed,
        padding: EdgeInsets.zero,
        constraints: BoxConstraints.tightFor(width: 40.r, height: 40.r),
        icon: Stack(
          clipBehavior: Clip.none,
          children: [
            Icon(icon, color: AppColors.textPrimary, size: 20.sp),
            if (showBadge)
              Positioned(
                top: 0,
                right: 0,
                child: Container(
                  width: 7.r,
                  height: 7.r,
                  decoration: BoxDecoration(
                    color: AppColors.primary,
                    shape: BoxShape.circle,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildSearchRow(TextTheme textTheme, AppLocalizations l10n) {
    return Row(
      children: [
        Expanded(
          child: TextField(
            controller: _searchController,
            style: TextStyle(color: AppColors.textPrimary, fontSize: 13.sp),
            decoration: InputDecoration(
              hintText: l10n.homeSearchHint,
              hintStyle: TextStyle(
                color: AppColors.textSecondary,
                fontSize: 13.sp,
              ),
              prefixIcon: Icon(
                Icons.search,
                color: AppColors.textSecondary,
                size: 19.sp,
              ),
              filled: true,
              fillColor: AppColors.surface,
              contentPadding: EdgeInsets.symmetric(
                horizontal: 14.w,
                vertical: 12.h,
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14.r),
                borderSide: BorderSide(color: AppColors.border),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14.r),
                borderSide: const BorderSide(color: AppColors.primary),
              ),
            ),
          ),
        ),
        SizedBox(width: 10.w),
        Container(
          width: 46.r,
          height: 46.r,
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(14.r),
            border: Border.all(color: AppColors.border),
          ),
          child: Icon(
            Icons.tune_rounded,
            color: AppColors.textPrimary,
            size: 19.sp,
          ),
        ),
      ],
    );
  }

  Widget _buildSectionHeader({
    required String title,
    required String actionText,
    required VoidCallback? onActionTap,
    required TextTheme textTheme,
    bool isGoldAction = false,
    VoidCallback? titleOnTap,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        GestureDetector(
          onTap: titleOnTap,
          behavior: HitTestBehavior.opaque,
          child: Text(
            title,
            style: textTheme.titleMedium?.copyWith(
              color: AppColors.textPrimary,
              fontSize: 17.sp,
              fontWeight: FontWeight.bold,
              fontFamily: 'Serif',
            ),
          ),
        ),
        if (actionText.isNotEmpty)
          GestureDetector(
            onTap: onActionTap,
            child: Text(
              actionText,
              style: textTheme.bodySmall?.copyWith(
                color: isGoldAction
                    ? AppColors.primaryLight
                    : AppColors.textSecondary,
                fontSize: 12.sp,
                fontWeight: isGoldAction ? FontWeight.w600 : FontWeight.w400,
              ),
            ),
          ),
      ],
    );
  }

  Widget _buildFeaturedCard(TextTheme textTheme, AppLocalizations l10n) {
    return Container(
      height: 175.h,
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18.r),
        color: AppColors.surface,
        border: Border.all(color: AppColors.border),
      ),
      clipBehavior: Clip.antiAlias,
      child: Stack(
        fit: StackFit.expand,
        children: [
          const _NetworkPhoto(
            url: 'https://images.unsplash.com/photo-1503177119275-0aa32b3a9368?auto=format&fit=crop&w=1000&q=80',
          ),
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  AppColors.background.withValues(alpha: 0.1),
                  AppColors.background.withValues(alpha: 0.85),
                ],
              ),
            ),
          ),
          Positioned(
            left: 14.w,
            right: 14.w,
            bottom: 14.h,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        l10n.gizaPlateau,
                        style: textTheme.labelSmall?.copyWith(
                          color: AppColors.primaryLight,
                          fontSize: 10.sp,
                          fontWeight: FontWeight.w600,
                          letterSpacing: 1.2,
                        ),
                      ),
                      SizedBox(height: 3.h),
                      Text(
                        l10n.greatPyramids,
                        style: textTheme.titleMedium?.copyWith(
                          color: AppColors.textPrimary,
                          fontSize: 16.sp,
                          fontWeight: FontWeight.bold,
                          fontFamily: 'Serif',
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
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
                      Icon(
                        Icons.star_rounded,
                        color: AppColors.primary,
                        size: 13.sp,
                      ),
                      SizedBox(width: 3.w),
                      Text(
                        '4.9',
                        style: TextStyle(
                          color: AppColors.primaryLight,
                          fontSize: 11.sp,
                          fontWeight: FontWeight.w600,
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
    );
  }

  Widget _buildCategoriesRow(TextTheme textTheme, AppLocalizations l10n) {
    return Row(
      children: List.generate(_categories.length, (index) {
        final cat = _categories[index];
        return Expanded(
          child: GestureDetector(
            onTap: () {
              Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => SearchResultsView(
                    query: [
                      l10n.categoryHistory,
                      l10n.categoryBeaches,
                      l10n.categoryMuseums,
                      l10n.categoryNature,
                    ][index],
                    categoryQuery: index == 0
                        ? l10n.categoryHistoricalSites
                        : index == 1
                        ? l10n.categoryBeaches
                        : index == 2
                        ? l10n.categoryMuseums
                        : l10n.categoryNature,
                    onDestinationTap: (item) => _openDestinationDetails(
                      context,
                      item.titleBuilder(l10n),
                      '${item.cityBuilder(l10n)} • ${item.categoryLabelBuilder(l10n)}',
                      item.rating,
                      item.imageUrl,
                      destinationId: item.id,
                      location: item.cityBuilder(l10n),
                      category: item.categoryLabelBuilder(l10n),
                    ),
                  ),
                ),
              );
            },
            child: Container(
              margin: EdgeInsets.only(
                right: index == _categories.length - 1 ? 0 : 8.w,
              ),
              padding: EdgeInsets.symmetric(vertical: 14.h),
              decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: BorderRadius.circular(14.r),
                border: Border.all(color: AppColors.border),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(cat.icon, color: AppColors.primary, size: 20.sp),
                  SizedBox(height: 6.h),
                  Text(
                    [
                      l10n.categoryHistory,
                      l10n.categoryBeaches,
                      l10n.categoryMuseums,
                      l10n.categoryNature,
                    ][index],
                    style: textTheme.bodySmall?.copyWith(
                      color: AppColors.textPrimary,
                      fontSize: 11.sp,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      }),
    );
  }

  Widget _buildRecommendedGrid(TextTheme textTheme, AppLocalizations l10n) {
    return Row(
      children: List.generate(_recommendedPlaces.length, (index) {
        final place = _recommendedPlaces[index];
        return Expanded(
          child: GestureDetector(
            onTap: () => _openDestinationDetails(
              context,
              index == 0 ? l10n.destKarnakTitle : l10n.siwaOasis,
              index == 0 ? l10n.destKarnakLocation : l10n.matrouh,
              place.rating,
              place.imageUrl,
              destinationId: index == 0 ? 'karnak' : 'siwa',
            ),
            child: Container(
              margin: EdgeInsets.only(
                right: index == _recommendedPlaces.length - 1 ? 0 : 12.w,
              ),
              decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: BorderRadius.circular(16.r),
                border: Border.all(color: AppColors.border),
              ),
              clipBehavior: Clip.antiAlias,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    height: 92.h,
                    width: double.infinity,
                    child: _NetworkPhoto(url: place.imageUrl),
                  ),
                  Padding(
                    padding: EdgeInsets.all(10.r),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          index == 0 ? l10n.destKarnakTitle : l10n.siwaOasis,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: textTheme.bodyMedium?.copyWith(
                            color: AppColors.textPrimary,
                            fontSize: 13.sp,
                            fontWeight: FontWeight.bold,
                            fontFamily: 'Serif',
                          ),
                        ),
                        SizedBox(height: 4.h),
                        Row(
                          children: [
                            Expanded(
                              child: Text(
                                index == 0
                                    ? l10n.destKarnakLocation
                                    : l10n.matrouh,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  color: AppColors.textSecondary,
                                  fontSize: 11.sp,
                                ),
                              ),
                            ),
                            SizedBox(width: 6.w),
                            Row(
                              children: [
                                Icon(
                                  Icons.star_rounded,
                                  color: AppColors.primary,
                                  size: 12.sp,
                                ),
                                SizedBox(width: 2.w),
                                Text(
                                  place.rating,
                                  style: TextStyle(
                                    color: AppColors.textSecondary,
                                    fontSize: 11.sp,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      }),
    );
  }

  Widget _buildPopularTripCard(TextTheme textTheme, AppLocalizations l10n) {
    return Container(
      padding: EdgeInsets.all(10.r),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(12.r),
            child: SizedBox(
              width: 72.r,
              height: 68.r,
              child: const _NetworkPhoto(
                url: 'https://images.unsplash.com/photo-1572252009286-268f99a37406?auto=format&fit=crop&w=600&q=80',
              ),
            ),
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.popularTripDuration,
                  style: TextStyle(
                    color: AppColors.primaryLight,
                    fontSize: 10.sp,
                    fontWeight: FontWeight.w600,
                    letterSpacing: 0.8,
                  ),
                ),
                SizedBox(height: 3.h),
                Text(
                  l10n.popularTripTitle,
                  style: textTheme.bodyMedium?.copyWith(
                    color: AppColors.textPrimary,
                    fontSize: 14.sp,
                    fontWeight: FontWeight.bold,
                    fontFamily: 'Serif',
                  ),
                ),
                SizedBox(height: 2.h),
                Text(
                  l10n.popularTripDescription,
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
    );
  }

  Widget _buildBottomNavBar(AppLocalizations l10n) {
    final items = [
      (label: l10n.navHome, icon: Icons.home_filled),
      (label: l10n.navExplore, icon: Icons.explore_outlined),
      (label: l10n.navMap, icon: Icons.map_outlined),
      (label: l10n.navProfile, icon: Icons.person_outline),
    ];

    return Container(
      decoration: BoxDecoration(
        color: AppColors.surface,
        border: Border(top: BorderSide(color: AppColors.border)),
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: EdgeInsets.symmetric(vertical: 8.h),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: List.generate(items.length, (index) {
              final item = items[index];
              final isSelected = _selectedNavIndex == index;
              final activeColor = AppColors.primary;

              return GestureDetector(
                onTap: () => setState(() => _selectedNavIndex = index),
                behavior: HitTestBehavior.opaque,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      item.icon,
                      color: isSelected ? activeColor : AppColors.textSecondary,
                      size: 20.sp,
                    ),
                    SizedBox(height: 4.h),
                    Text(
                      item.label,
                      style: TextStyle(
                        color: isSelected
                            ? activeColor
                            : AppColors.textSecondary,
                        fontSize: 11.sp,
                        fontWeight: isSelected
                            ? FontWeight.w600
                            : FontWeight.w400,
                      ),
                    ),
                  ],
                ),
              );
            }),
          ),
        ),
      ),
    );
  }
}

class _ExploreTabBody extends StatefulWidget {
  final List<_ExploreDestinationItem> destinations;
  final ValueChanged<_ExploreDestinationItem> onDestinationTap;
  final ValueChanged<String> onSelectCategoryFromHome;

  const _ExploreTabBody({
    required this.destinations,
    required this.onDestinationTap,
    required this.onSelectCategoryFromHome,
  });

  @override
  State<_ExploreTabBody> createState() => _ExploreTabBodyState();
}

class _ExploreTabBodyState extends State<_ExploreTabBody> {
  final TextEditingController _exploreSearchController =
      TextEditingController();
  int _selectedFilterIndex = 0;

  final List<_HomeDestinationCategory?> _filters = const [
    null,
    _HomeDestinationCategory.history,
    _HomeDestinationCategory.beaches,
    _HomeDestinationCategory.museums,
    _HomeDestinationCategory.nature,
  ];

  String _filterLabel(AppLocalizations l10n, _HomeDestinationCategory? type) {
    if (type == null) return l10n.categoryAll;
    return switch (type) {
      _HomeDestinationCategory.history => l10n.categoryHistory,
      _HomeDestinationCategory.beaches => l10n.categoryBeaches,
      _HomeDestinationCategory.museums => l10n.categoryMuseums,
      _HomeDestinationCategory.nature => l10n.categoryNature,
    };
  }

  @override
  void dispose() {
    _exploreSearchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final l10n = AppLocalizations.of(context)!;
    final query = _exploreSearchController.text.trim().toLowerCase();
    final selectedFilter = _filters[_selectedFilterIndex];

    final filteredList = widget.destinations.where((item) {
      final matchesCategory =
          selectedFilter == null || item.category == selectedFilter;
      final matchesQuery =
          query.isEmpty ||
          item.titleBuilder(l10n).toLowerCase().contains(query) ||
          item.locationBuilder(l10n).toLowerCase().contains(query);
      return matchesCategory && matchesQuery;
    }).toList();

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 14.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l10n.exploreTitle,
            style: textTheme.headlineSmall?.copyWith(
              color: AppColors.textPrimary,
              fontSize: 22.sp,
              fontWeight: FontWeight.bold,
              fontFamily: 'Serif',
            ),
          ),
          SizedBox(height: 14.h),
          TextField(
            controller: _exploreSearchController,
            onChanged: (_) => setState(() {}),
            style: TextStyle(color: AppColors.textPrimary, fontSize: 13.sp),
            decoration: InputDecoration(
              hintText: l10n.searchHint,
              hintStyle: TextStyle(
                color: AppColors.textSecondary,
                fontSize: 13.sp,
              ),
              prefixIcon: Icon(
                Icons.search,
                color: AppColors.textSecondary,
                size: 19.sp,
              ),
              filled: true,
              fillColor: AppColors.surface,
              contentPadding: EdgeInsets.symmetric(
                horizontal: 14.w,
                vertical: 12.h,
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14.r),
                borderSide: BorderSide(color: AppColors.border),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14.r),
                borderSide: const BorderSide(color: AppColors.primary),
              ),
            ),
          ),
          SizedBox(height: 14.h),
          SizedBox(
            height: 36.h,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: _filters.length,
              separatorBuilder: (_, __) => SizedBox(width: 8.w),
              itemBuilder: (context, index) {
                final isSelected = _selectedFilterIndex == index;
                return GestureDetector(
                  onTap: () => setState(() => _selectedFilterIndex = index),
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: 16.w),
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: isSelected ? AppColors.primary : AppColors.surface,
                      borderRadius: BorderRadius.circular(20.r),
                      border: Border.all(
                        color: isSelected
                            ? AppColors.primary
                            : AppColors.border,
                      ),
                    ),
                    child: Text(
                      _filterLabel(l10n, _filters[index]),
                      style: TextStyle(
                        color: isSelected
                            ? AppColors.background
                            : AppColors.textSecondary,
                        fontSize: 12.sp,
                        fontWeight: isSelected
                            ? FontWeight.w600
                            : FontWeight.w500,
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          SizedBox(height: 16.h),
          Expanded(
            child: filteredList.isEmpty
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
                    itemCount: filteredList.length,
                    separatorBuilder: (_, __) => SizedBox(height: 14.h),
                    itemBuilder: (context, index) {
                      final item = filteredList[index];
                      return GestureDetector(
                        onTap: () => widget.onDestinationTap(item),
                        child: Container(
                          decoration: BoxDecoration(
                            color: AppColors.surface,
                            borderRadius: BorderRadius.circular(16.r),
                            border: Border.all(color: AppColors.border),
                          ),
                          clipBehavior: Clip.antiAlias,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              SizedBox(
                                height: 145.h,
                                width: double.infinity,
                                child: Stack(
                                  fit: StackFit.expand,
                                  children: [
                                    _NetworkPhoto(url: item.imageUrl),
                                    Positioned(
                                      top: 10.h,
                                      left: 10.w,
                                      child: Container(
                                        padding: EdgeInsets.symmetric(
                                          horizontal: 8.w,
                                          vertical: 4.h,
                                        ),
                                        decoration: BoxDecoration(
                                          color: AppColors.background
                                              .withValues(alpha: 0.85),
                                          borderRadius: BorderRadius.circular(
                                            10.r,
                                          ),
                                          border: Border.all(
                                            color: AppColors.primary.withValues(
                                              alpha: 0.45,
                                            ),
                                          ),
                                        ),
                                        child: Row(
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            Icon(
                                              Icons.star_rounded,
                                              color: AppColors.primary,
                                              size: 13.sp,
                                            ),
                                            SizedBox(width: 3.w),
                                            Text(
                                              item.rating,
                                              style: TextStyle(
                                                color: AppColors.primaryLight,
                                                fontSize: 11.sp,
                                                fontWeight: FontWeight.w600,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Padding(
                                padding: EdgeInsets.all(12.r),
                                child: Row(
                                  children: [
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            item.titleBuilder(l10n),
                                            style: textTheme.titleMedium
                                                ?.copyWith(
                                                  color: AppColors.textPrimary,
                                                  fontSize: 15.sp,
                                                  fontWeight: FontWeight.bold,
                                                  fontFamily: 'Serif',
                                                ),
                                          ),
                                          SizedBox(height: 3.h),
                                          Row(
                                            children: [
                                              Icon(
                                                Icons.location_on_outlined,
                                                color: AppColors.primary,
                                                size: 13.sp,
                                              ),
                                              SizedBox(width: 4.w),
                                              Text(
                                                item.locationBuilder(l10n),
                                                style: TextStyle(
                                                  color:
                                                      AppColors.textSecondary,
                                                  fontSize: 11.sp,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),
                                    ),
                                    Icon(
                                      Icons.chevron_right_rounded,
                                      color: AppColors.textSecondary,
                                      size: 20.sp,
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}

class _NetworkPhoto extends StatelessWidget {
  final String url;
  const _NetworkPhoto({required this.url});

  @override
  Widget build(BuildContext context) {
    return Image.network(
      url,
      fit: BoxFit.cover,
      loadingBuilder: (context, child, progress) {
        if (progress == null) return child;
        return const Center(
          child: CircularProgressIndicator(
            strokeWidth: 2,
            color: AppColors.primary,
          ),
        );
      },
      errorBuilder: (context, error, stackTrace) {
        return Container(
          color: AppColors.surfaceElevated,
          alignment: Alignment.center,
          child: Icon(
            Icons.image_not_supported_outlined,
            color: AppColors.primary,
            size: 26.sp,
          ),
        );
      },
    );
  }
}

class _CategoryItem {
  final IconData icon;
  const _CategoryItem({required this.icon});
}

class _PlaceItem {
  final String rating;
  final String imageUrl;
  const _PlaceItem({required this.rating, required this.imageUrl});
}

enum _HomeDestinationCategory { history, beaches, museums, nature }

class _ExploreDestinationItem {
  final String id;
  final String Function(AppLocalizations) titleBuilder;
  final String Function(AppLocalizations) locationBuilder;
  final String rating;
  final _HomeDestinationCategory category;
  final String imageUrl;
  const _ExploreDestinationItem({
    required this.id,
    required this.titleBuilder,
    required this.locationBuilder,
    required this.rating,
    required this.category,
    required this.imageUrl,
  });
}

String _karnakTitle(AppLocalizations l10n) => l10n.destKarnakTitle;
String _karnakLocation(AppLocalizations l10n) => l10n.destKarnakLocation;
String _sharmTitle(AppLocalizations l10n) => l10n.destSharmTitle;
String _sharmLocation(AppLocalizations l10n) => l10n.destSharmLocation;
String _gemTitle(AppLocalizations l10n) => l10n.destGemTitle;
String _gemLocation(AppLocalizations l10n) => l10n.destGemLocation;
