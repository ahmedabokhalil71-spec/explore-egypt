import 'package:explore_egypt/core/theme/app_colors.dart';
import 'package:explore_egypt/features/categories/presentation/widget/categories_grid.dart';
import 'package:explore_egypt/features/categories/presentation/widget/categories_header.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';

class CategoriesScreen extends StatelessWidget {
  const CategoriesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    Theme.of(context);
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 14.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const CategoriesHeader(),
              Gap(18.h),
              const CategoriesGrid(),
              Gap(20.h),
            ],
          ),
        ),
      ),
      // bottomNavigationBar: const CategoriesBottomNavBar(),
    );
  }
}
