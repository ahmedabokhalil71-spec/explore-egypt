// ignore_for_file: deprecated_member_use

import 'package:explore_egypt/core/theme/app_colors.dart';
import 'package:explore_egypt/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class HomeBottomNavBar extends StatelessWidget {
  const HomeBottomNavBar({super.key});

  static final ValueNotifier<int> currentIndex = ValueNotifier<int>(0);
  static final Set<int> visitedTabs = {0};

  static void selectTab(int index) {
    visitedTabs.add(index);
    currentIndex.value = index;
  }

  static void reset() {
    visitedTabs
      ..clear()
      ..add(0);
    currentIndex.value = 0;
  }

  @override
  Widget build(BuildContext context) {
    Theme.of(context);
    final l10n = AppLocalizations.of(context)!;

    return ValueListenableBuilder<int>(
      valueListenable: currentIndex,
      builder: (context, index, _) {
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
                children: [
                  GestureDetector(
                    onTap: () => selectTab(0),
                    behavior: HitTestBehavior.opaque,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          index == 0 ? Icons.home_filled : Icons.home_outlined,
                          color: index == 0
                              ? AppColors.primary
                              : AppColors.textSecondary,
                          size: 20.sp,
                        ),
                        SizedBox(height: 4.h),
                        Text(
                          l10n.navHome,
                          style: TextStyle(
                            color: index == 0
                                ? AppColors.primary
                                : AppColors.textSecondary,
                            fontSize: 11.sp,
                            fontWeight: index == 0
                                ? FontWeight.w600
                                : FontWeight.w400,
                          ),
                        ),
                      ],
                    ),
                  ),
                  GestureDetector(
                    onTap: () => selectTab(1),
                    behavior: HitTestBehavior.opaque,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          index == 1 ? Icons.explore : Icons.explore_outlined,
                          color: index == 1
                              ? AppColors.primary
                              : AppColors.textSecondary,
                          size: 20.sp,
                        ),
                        SizedBox(height: 4.h),
                        Text(
                          l10n.navExplore,
                          style: TextStyle(
                            color: index == 1
                                ? AppColors.primary
                                : AppColors.textSecondary,
                            fontSize: 11.sp,
                            fontWeight: index == 1
                                ? FontWeight.w600
                                : FontWeight.w400,
                          ),
                        ),
                      ],
                    ),
                  ),
                  GestureDetector(
                    onTap: () => selectTab(2),
                    behavior: HitTestBehavior.opaque,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          index == 2 ? Icons.map : Icons.map_outlined,
                          color: index == 2
                              ? AppColors.primary
                              : AppColors.textSecondary,
                          size: 20.sp,
                        ),
                        SizedBox(height: 4.h),
                        Text(
                          l10n.navMap,
                          style: TextStyle(
                            color: index == 2
                                ? AppColors.primary
                                : AppColors.textSecondary,
                            fontSize: 11.sp,
                            fontWeight: index == 2
                                ? FontWeight.w600
                                : FontWeight.w400,
                          ),
                        ),
                      ],
                    ),
                  ),
                  GestureDetector(
                    onTap: () => selectTab(3),
                    behavior: HitTestBehavior.opaque,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          index == 3 ? Icons.person : Icons.person_outline,
                          color: index == 3
                              ? AppColors.primary
                              : AppColors.textSecondary,
                          size: 20.sp,
                        ),
                        SizedBox(height: 4.h),
                        Text(
                          l10n.navProfile,
                          style: TextStyle(
                            color: index == 3
                                ? AppColors.primary
                                : AppColors.textSecondary,
                            fontSize: 11.sp,
                            fontWeight: index == 3
                                ? FontWeight.w600
                                : FontWeight.w400,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
