// import 'package:explore_egypt/core/theme/app_colors.dart';
// import 'package:explore_egypt/features/categories/presentation/widget/categories_bottom_nav_bar.dart';
// import 'package:explore_egypt/features/categories/presentation/widget/categories_grid.dart';
// import 'package:explore_egypt/features/categories/presentation/widget/categories_header.dart';
// import 'package:explore_egypt/l10n/app_localizations.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:gap/gap.dart';

// enum ExperienceCategoryType {
//   historical,
//   beaches,
//   museums,
//   nature,
//   adventures,
//   cities,
// }

// class ExperienceCategoryItem {
//   final ExperienceCategoryType type;
//   final String Function(AppLocalizations l10n) titleBuilder;
//   final int count;
//   final String imageUrl;
//   final IconData icon;

//   const ExperienceCategoryItem({
//     required this.type,
//     required this.titleBuilder,
//     required this.count,
//     required this.imageUrl,
//     required this.icon,
//   });
// }

// class CategoriesScope extends InheritedWidget {
//   final VoidCallback? onBack;
//   final ValueChanged<ExperienceCategoryType>? onCategoryTap;
//   final int currentBottomNavIndex;
//   final ValueChanged<int> onBottomNavTap;

//   const CategoriesScope({
//     super.key,
//     required this.onBack,
//     required this.onCategoryTap,
//     required this.currentBottomNavIndex,
//     required this.onBottomNavTap,
//     required super.child,
//   });

//   static CategoriesScope of(BuildContext context) {
//     final scope = context.dependOnInheritedWidgetOfExactType<CategoriesScope>();
//     assert(scope != null, 'No CategoriesScope found in context');
//     return scope!;
//   }

//   @override
//   bool updateShouldNotify(CategoriesScope oldWidget) {
//     return onBack != oldWidget.onBack ||
//         onCategoryTap != oldWidget.onCategoryTap ||
//         currentBottomNavIndex != oldWidget.currentBottomNavIndex ||
//         onBottomNavTap != oldWidget.onBottomNavTap;
//   }
// }

// class CategoriesView extends StatefulWidget {
//   final bool showBottomBar;
//   final VoidCallback? onBack;
//   final ValueChanged<ExperienceCategoryType>? onCategoryTap;

//   const CategoriesView({
//     super.key,
//     this.showBottomBar = true,
//     this.onBack,
//     this.onCategoryTap,
//   });

//   @override
//   State<CategoriesView> createState() => _CategoriesViewState();
// }

// class _CategoriesViewState extends State<CategoriesView> {
//   int _currentBottomNavIndex = 1;

//   void _onBottomNavTap(int index) {
//     setState(() {
//       _currentBottomNavIndex = index;
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     if (AppLocalizations.of(context) == null) return const SizedBox.shrink();

//     return CategoriesScope(
//       onBack: widget.onBack,
//       onCategoryTap: widget.onCategoryTap,
//       currentBottomNavIndex: _currentBottomNavIndex,
//       onBottomNavTap: _onBottomNavTap,
//       child: Scaffold(
//         backgroundColor: AppColors.background,
//         body: SafeArea(
//           child: Padding(
//             padding: EdgeInsetsDirectional.symmetric(horizontal: 20.w),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Gap(16.h),
//                 const CategoriesHeader(),
//                 Gap(20.h),
//                 const Expanded(child: CategoriesGrid()),
//                 Gap(12.h),
//               ],
//             ),
//           ),
//         ),
//         bottomNavigationBar: widget.showBottomBar
//             ? const CategoriesBottomNavBar()
//             : null,
//       ),
//     );
//   }
// }
// ignore_for_file: deprecated_member_use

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
