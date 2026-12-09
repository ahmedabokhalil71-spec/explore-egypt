import 'package:explore_egypt/core/theme/app_colors.dart';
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
    _CategoryItem(title: 'History', icon: Icons.account_balance_outlined),
    _CategoryItem(title: 'Beaches', icon: Icons.beach_access_outlined),
    _CategoryItem(title: 'Museums', icon: Icons.museum_outlined),
    _CategoryItem(title: 'Nature', icon: Icons.terrain_outlined),
  ];

  final List<_PlaceItem> _recommendedPlaces = const [
    _PlaceItem(
      title: 'Karnak Temple',
      subtitle: 'Luxor',
      rating: '4.9',
      imageUrl: 'https://images.unsplash.com/photo-1568322445389-f64ac2515020?auto=format&fit=crop&w=800&q=80',
    ),
    _PlaceItem(
      title: 'Siwa Oasis',
      subtitle: 'Matrouh',
      rating: '4.8',
      imageUrl: 'https://images.unsplash.com/photo-1572252009286-268f99a37406?auto=format&fit=crop&w=800&q=80',
    ),
  ];

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 14.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildHeader(textTheme),
              SizedBox(height: 18.h),
              _buildSearchRow(textTheme),
              SizedBox(height: 24.h),
              _buildSectionHeader(
                title: 'Featured',
                actionText: "Editor's Pick",
                onActionTap: () {},
                textTheme: textTheme,
                isGoldAction: true,
              ),
              SizedBox(height: 12.h),
              _buildFeaturedCard(textTheme),
              SizedBox(height: 24.h),
              _buildSectionHeader(
                title: 'Categories',
                actionText: 'See all',
                onActionTap: () {},
                textTheme: textTheme,
              ),
              SizedBox(height: 12.h),
              _buildCategoriesRow(textTheme),
              SizedBox(height: 24.h),
              _buildSectionHeader(
                title: 'Recommended',
                actionText: 'View all',
                onActionTap: () {},
                textTheme: textTheme,
              ),
              SizedBox(height: 12.h),
              _buildRecommendedGrid(textTheme),
              SizedBox(height: 24.h),
              _buildSectionHeader(
                title: 'Popular Trips',
                actionText: '',
                onActionTap: null,
                textTheme: textTheme,
              ),
              SizedBox(height: 12.h),
              _buildPopularTripCard(textTheme),
              SizedBox(height: 20.h),
            ],
          ),
        ),
      ),
      bottomNavigationBar: _buildBottomNavBar(),
    );
  }

  Widget _buildHeader(TextTheme textTheme) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'GOOD MORNING',
              style: textTheme.labelSmall?.copyWith(
                color: AppColors.primaryLight,
                fontSize: 10.sp,
                fontWeight: FontWeight.w600,
                letterSpacing: 1.4,
              ),
            ),
            SizedBox(height: 2.h),
            Text(
              'Amira Hassan',
              style: textTheme.headlineSmall?.copyWith(
                color: AppColors.textPrimary,
                fontSize: 22.sp,
                fontWeight: FontWeight.bold,
                fontFamily: 'Serif',
              ),
            ),
          ],
        ),
        Container(
          width: 40.r,
          height: 40.r,
          decoration: BoxDecoration(
            color: AppColors.surface,
            shape: BoxShape.circle,
            border: Border.all(color: AppColors.border),
          ),
          child: Stack(
            alignment: Alignment.center,
            children: [
              Icon(
                Icons.notifications_none_rounded,
                color: AppColors.textPrimary,
                size: 20.sp,
              ),
              Positioned(
                top: 9.h,
                right: 10.w,
                child: Container(
                  width: 7.r,
                  height: 7.r,
                  decoration: const BoxDecoration(
                    color: AppColors.primary,
                    shape: BoxShape.circle,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildSearchRow(TextTheme textTheme) {
    return Row(
      children: [
        Expanded(
          child: TextField(
            controller: _searchController,
            style: TextStyle(color: AppColors.textPrimary, fontSize: 13.sp),
            decoration: InputDecoration(
              hintText: 'Search Pyramids, Luxor, Nile...',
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
                borderSide: const BorderSide(color: AppColors.border),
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
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: textTheme.titleMedium?.copyWith(
            color: AppColors.textPrimary,
            fontSize: 17.sp,
            fontWeight: FontWeight.bold,
            fontFamily: 'Serif',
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

  Widget _buildFeaturedCard(TextTheme textTheme) {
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
                  AppColors.black.withValues(alpha: 0.1),
                  AppColors.black.withValues(alpha: 0.85),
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
                        'GIZA PLATEAU',
                        style: textTheme.labelSmall?.copyWith(
                          color: AppColors.primaryLight,
                          fontSize: 10.sp,
                          fontWeight: FontWeight.w600,
                          letterSpacing: 1.2,
                        ),
                      ),
                      SizedBox(height: 3.h),
                      Text(
                        'Great Pyramids & Sphinx',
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

  Widget _buildCategoriesRow(TextTheme textTheme) {
    return Row(
      children: List.generate(_categories.length, (index) {
        final cat = _categories[index];
        return Expanded(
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
                  cat.title,
                  style: textTheme.bodySmall?.copyWith(
                    color: AppColors.textPrimary,
                    fontSize: 11.sp,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        );
      }),
    );
  }

  Widget _buildRecommendedGrid(TextTheme textTheme) {
    return Row(
      children: List.generate(_recommendedPlaces.length, (index) {
        final place = _recommendedPlaces[index];
        return Expanded(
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
                        place.title,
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
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            place.subtitle,
                            style: TextStyle(
                              color: AppColors.textSecondary,
                              fontSize: 11.sp,
                            ),
                          ),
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
        );
      }),
    );
  }

  Widget _buildPopularTripCard(TextTheme textTheme) {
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
                  '3 DAYS • ASWAN TO LUXOR',
                  style: TextStyle(
                    color: AppColors.primaryLight,
                    fontSize: 10.sp,
                    fontWeight: FontWeight.w600,
                    letterSpacing: 0.8,
                  ),
                ),
                SizedBox(height: 3.h),
                Text(
                  'Royal Nile Felucca Voyage',
                  style: textTheme.bodyMedium?.copyWith(
                    color: AppColors.textPrimary,
                    fontSize: 14.sp,
                    fontWeight: FontWeight.bold,
                    fontFamily: 'Serif',
                  ),
                ),
                SizedBox(height: 2.h),
                Text(
                  'Private guide & sunset dining',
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

  Widget _buildBottomNavBar() {
    final items = const [
      (label: 'Home', icon: Icons.home_filled),
      (label: 'Explore', icon: Icons.explore_outlined),
      (label: 'Map', icon: Icons.map_outlined),
      (label: 'Profile', icon: Icons.person_outline),
    ];

    return Container(
      decoration: const BoxDecoration(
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
  final String title;
  final IconData icon;
  const _CategoryItem({required this.title, required this.icon});
}

class _PlaceItem {
  final String title;
  final String subtitle;
  final String rating;
  final String imageUrl;
  const _PlaceItem({
    required this.title,
    required this.subtitle,
    required this.rating,
    required this.imageUrl,
  });
}
