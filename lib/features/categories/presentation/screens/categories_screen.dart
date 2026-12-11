import 'package:explore_egypt/core/theme/app_colors.dart';
import 'package:explore_egypt/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

enum ExperienceCategoryType {
  historical,
  beaches,
  museums,
  nature,
  adventures,
  cities,
}

class ExperienceCategoryItem {
  final ExperienceCategoryType type;
  final String Function(AppLocalizations l10n) titleBuilder;
  final int count;
  final String imageUrl;
  final IconData icon;

  const ExperienceCategoryItem({
    required this.type,
    required this.titleBuilder,
    required this.count,
    required this.imageUrl,
    required this.icon,
  });
}

class CategoriesView extends StatefulWidget {
  final bool showBottomBar;
  final VoidCallback? onBack;
  final ValueChanged<ExperienceCategoryType>? onCategoryTap;

  const CategoriesView({
    super.key,
    this.showBottomBar = true,
    this.onBack,
    this.onCategoryTap,
  });

  @override
  State<CategoriesView> createState() => _CategoriesViewState();
}

class _CategoriesViewState extends State<CategoriesView> {
  int _currentBottomNavIndex = 1;

  final List<ExperienceCategoryItem> _categories = [
    ExperienceCategoryItem(
      type: ExperienceCategoryType.historical,
      titleBuilder: (l10n) => l10n.categoryHistoricalSites,
      count: 42,
      imageUrl: 'https://images.unsplash.com/photo-1568322445389-f64ac2515020?auto=format&fit=crop&w=800&q=80',
      icon: Icons.account_balance_outlined,
    ),
    ExperienceCategoryItem(
      type: ExperienceCategoryType.beaches,
      titleBuilder: (l10n) => l10n.categoryBeaches,
      count: 28,
      imageUrl: 'https://images.unsplash.com/photo-1544551763-46a013bb70d5?auto=format&fit=crop&w=800&q=80',
      icon: Icons.beach_access_outlined,
    ),
    ExperienceCategoryItem(
      type: ExperienceCategoryType.museums,
      titleBuilder: (l10n) => l10n.categoryMuseums,
      count: 19,
      imageUrl: 'https://images.unsplash.com/photo-1572252009286-268acec5ca0a?auto=format&fit=crop&w=800&q=80',
      icon: Icons.museum_outlined,
    ),
    ExperienceCategoryItem(
      type: ExperienceCategoryType.nature,
      titleBuilder: (l10n) => l10n.categoryNature,
      count: 24,
      imageUrl: 'https://images.unsplash.com/photo-1506744038136-46273834b3fb?auto=format&fit=crop&w=800&q=80',
      icon: Icons.landscape_outlined,
    ),
    ExperienceCategoryItem(
      type: ExperienceCategoryType.adventures,
      titleBuilder: (l10n) => l10n.categoryAdventures,
      count: 31,
      imageUrl: 'https://images.unsplash.com/photo-1501785888041-af3ef285b470?auto=format&fit=crop&w=800&q=80',
      icon: Icons.sailing_outlined,
    ),
    ExperienceCategoryItem(
      type: ExperienceCategoryType.cities,
      titleBuilder: (l10n) => l10n.categoryCities,
      count: 14,
      imageUrl: 'https://images.unsplash.com/photo-1539768942893-daf53e448371?auto=format&fit=crop&w=800&q=80',
      icon: Icons.location_city_outlined,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    if (l10n == null) return const SizedBox.shrink();

    final textTheme = Theme.of(context).textTheme;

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
                          l10n.categoriesTitle,
                          style: textTheme.headlineSmall?.copyWith(
                            color: AppColors.textPrimary,
                            fontSize: 24.sp,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 4.h),
                        Text(
                          l10n.categoriesSubtitle,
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
              SizedBox(height: 20.h),
              Expanded(
                child: GridView.builder(
                  physics: const BouncingScrollPhysics(),
                  itemCount: _categories.length,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 14.w,
                    mainAxisSpacing: 14.h,
                    childAspectRatio: 1.05,
                  ),
                  itemBuilder: (context, index) {
                    final item = _categories[index];
                    return _CategoryGridCard(
                      title: item.titleBuilder(l10n),
                      countLabel: l10n.destinationsCount(item.count),
                      imageUrl: item.imageUrl,
                      icon: item.icon,
                      onTap: () => widget.onCategoryTap?.call(item.type),
                    );
                  },
                ),
              ),
              SizedBox(height: 12.h),
            ],
          ),
        ),
      ),
      bottomNavigationBar: widget.showBottomBar
          ? _buildBottomNavigationBar(l10n)
          : null,
    );
  }

  Widget _buildBottomNavigationBar(AppLocalizations l10n) {
    return Container(
      decoration: BoxDecoration(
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

class _CategoryGridCard extends StatelessWidget {
  final String title;
  final String countLabel;
  final String imageUrl;
  final IconData icon;
  final VoidCallback onTap;

  const _CategoryGridCard({
    required this.title,
    required this.countLabel,
    required this.imageUrl,
    required this.icon,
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
        child: Stack(
          fit: StackFit.expand,
          children: [
            Image.network(
              imageUrl,
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) => Container(
                color: AppColors.surfaceElevated,
                child: Icon(icon, color: AppColors.primary, size: 32.sp),
              ),
            ),
            Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    AppColors.background.withValues(alpha: 0.15),
                    AppColors.background.withValues(alpha: 0.85),
                  ],
                ),
              ),
            ),
            Padding(
              padding: EdgeInsets.all(14.r),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(icon, color: AppColors.primary, size: 18.sp),
                  SizedBox(height: 6.h),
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
                    countLabel,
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
    );
  }
}
