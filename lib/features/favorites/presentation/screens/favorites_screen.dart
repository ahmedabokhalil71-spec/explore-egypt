import 'package:explore_egypt/core/theme/app_colors.dart';
import 'package:explore_egypt/features/favorites/presentation/widget/favorites_header.dart';
import 'package:explore_egypt/features/favorites/presentation/widget/favorites_items_list.dart';
import 'package:explore_egypt/features/favorites/presentation/widget/favorites_tab_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    Theme.of(context);
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 16.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const FavoritesHeader(),
              Gap(24.h),
              const FavoritesTabBar(),
              Gap(20.h),
              const FavoritesItemsList(),
              Gap(20.h),
            ],
          ),
        ),
      ),
    );
  }
}
