import 'package:explore_egypt/core/theme/app_colors.dart';
import 'package:explore_egypt/features/recommended/presentation/widget/recommended_filter_bar.dart';
import 'package:explore_egypt/features/recommended/presentation/widget/recommended_header.dart';
import 'package:explore_egypt/features/recommended/presentation/widget/recommended_results_list.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:material_ui/material_ui.dart';

class RecommendedScreen extends StatelessWidget {
  const RecommendedScreen({super.key});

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
              const RecommendedHeader(),
              Gap(18.h),
              const RecommendedFilterBar(),
              Gap(24.h),
              const RecommendedResultsList(),
              Gap(20.h),
            ],
          ),
        ),
      ),
    );
  }
}
