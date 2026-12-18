import 'package:explore_egypt/core/theme/app_colors.dart';
import 'package:explore_egypt/features/explore/presentation/widget/explore_category_filter_list.dart';
import 'package:explore_egypt/features/explore/presentation/widget/explore_destinations_list.dart';
import 'package:explore_egypt/features/explore/presentation/widget/explore_header.dart';
import 'package:explore_egypt/features/explore/presentation/widget/explore_search_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';

class ExploreDestinationsView extends StatelessWidget {
  const ExploreDestinationsView({super.key});

  @override
  Widget build(BuildContext context) {
    Theme.of(context);
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsetsDirectional.symmetric(horizontal: 20.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Gap(16.h),
              const ExploreHeader(),
              Gap(16.h),
              const ExploreSearchBar(),
              Gap(16.h),
              const ExploreCategoryFilterList(),
              Gap(20.h),
              const Expanded(child: ExploreDestinationsList()),
            ],
          ),
        ),
      ),
    );
  }
}
