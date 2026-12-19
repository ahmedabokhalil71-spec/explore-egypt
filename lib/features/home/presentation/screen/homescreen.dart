// ignore_for_file: deprecated_member_use

import 'package:explore_egypt/core/theme/app_colors.dart';
import 'package:explore_egypt/features/explore/presentation/screen/explore_destinations_screen.dart';
import 'package:explore_egypt/features/home/presentation/widget/home_bottom_nav_bar.dart';
import 'package:explore_egypt/features/home/presentation/widget/home_categories_header.dart';
import 'package:explore_egypt/features/home/presentation/widget/home_categories_row.dart';
import 'package:explore_egypt/features/home/presentation/widget/home_featured_card.dart';
import 'package:explore_egypt/features/home/presentation/widget/home_header.dart';
import 'package:explore_egypt/features/home/presentation/widget/home_popular_trip_card.dart';
import 'package:explore_egypt/features/home/presentation/widget/home_popular_trips_header.dart';
import 'package:explore_egypt/features/home/presentation/widget/home_recommended_grid.dart';
import 'package:explore_egypt/features/home/presentation/widget/home_recommended_header.dart';
import 'package:explore_egypt/features/home/presentation/widget/home_search_row.dart';
import 'package:explore_egypt/features/home/presentation/widget/home_section_header.dart';
import 'package:explore_egypt/features/map/presentation/screens/map_screen.dart';
import 'package:explore_egypt/features/profile/presentation/screens/profile_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    Theme.of(context);
    return Scaffold(
      backgroundColor: AppColors.background,
      body: ValueListenableBuilder<int>(
        valueListenable: HomeBottomNavBar.currentIndex,
        builder: (context, index, _) {
          return IndexedStack(
            index: index,
            children: [
              SafeArea(
                child: SingleChildScrollView(
                  padding: EdgeInsets.symmetric(
                    horizontal: 20.w,
                    vertical: 14.h,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const HomeHeader(),
                      Gap(18.h),
                      const HomeSearchRow(),
                      Gap(24.h),
                      const HomeSectionHeader(),
                      Gap(12.h),
                      const HomeFeaturedCard(),
                      Gap(24.h),
                      const HomeCategoriesHeader(),
                      Gap(12.h),
                      const HomeCategoriesRow(),
                      Gap(24.h),
                      const HomeRecommendedHeader(),
                      Gap(12.h),
                      const HomeRecommendedGrid(),
                      Gap(24.h),
                      const HomePopularTripsHeader(),
                      Gap(12.h),
                      const HomePopularTripCard(),
                      Gap(20.h),
                    ],
                  ),
                ),
              ),
              HomeBottomNavBar.visitedTabs.contains(1)
                  ? const ExploreDestinationsView()
                  : const SizedBox.shrink(),
              HomeBottomNavBar.visitedTabs.contains(2)
                  ? const MapScreen()
                  : const SizedBox.shrink(),
              HomeBottomNavBar.visitedTabs.contains(3)
                  ? const SettingsView()
                  : const SizedBox.shrink(),
            ],
          );
        },
      ),
      bottomNavigationBar: const HomeBottomNavBar(),
    );
  }
}
