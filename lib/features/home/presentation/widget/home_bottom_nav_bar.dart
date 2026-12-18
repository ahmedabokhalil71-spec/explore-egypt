// ignore_for_file: deprecated_member_use

import 'package:explore_egypt/core/theme/app_colors.dart';
import 'package:explore_egypt/features/home/presentation/cubit/home_nav_cubit.dart';
import 'package:explore_egypt/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class HomeBottomNavBar extends StatelessWidget {
  const HomeBottomNavBar({super.key});

  @override
  Widget build(BuildContext context) {
    Theme.of(context);
    final l10n = AppLocalizations.of(context)!;

    return BlocBuilder<HomeNavCubit, HomeNavState>(
      builder: (context, state) {
        final currentIndex = state.currentIndex;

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
                    onTap: () => context.read<HomeNavCubit>().changeTab(0),
                    behavior: HitTestBehavior.opaque,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          currentIndex == 0
                              ? Icons.home_filled
                              : Icons.home_outlined,
                          color: currentIndex == 0
                              ? AppColors.primary
                              : AppColors.textSecondary,
                          size: 20.sp,
                        ),
                        SizedBox(height: 4.h),
                        Text(
                          l10n.navHome,
                          style: TextStyle(
                            color: currentIndex == 0
                                ? AppColors.primary
                                : AppColors.textSecondary,
                            fontSize: 11.sp,
                            fontWeight: currentIndex == 0
                                ? FontWeight.w600
                                : FontWeight.w400,
                          ),
                        ),
                      ],
                    ),
                  ),
                  GestureDetector(
                    onTap: () => context.read<HomeNavCubit>().changeTab(1),
                    behavior: HitTestBehavior.opaque,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          currentIndex == 1
                              ? Icons.explore
                              : Icons.explore_outlined,
                          color: currentIndex == 1
                              ? AppColors.primary
                              : AppColors.textSecondary,
                          size: 20.sp,
                        ),
                        SizedBox(height: 4.h),
                        Text(
                          l10n.navExplore,
                          style: TextStyle(
                            color: currentIndex == 1
                                ? AppColors.primary
                                : AppColors.textSecondary,
                            fontSize: 11.sp,
                            fontWeight: currentIndex == 1
                                ? FontWeight.w600
                                : FontWeight.w400,
                          ),
                        ),
                      ],
                    ),
                  ),
                  GestureDetector(
                    onTap: () => context.read<HomeNavCubit>().changeTab(2),
                    behavior: HitTestBehavior.opaque,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          currentIndex == 2 ? Icons.map : Icons.map_outlined,
                          color: currentIndex == 2
                              ? AppColors.primary
                              : AppColors.textSecondary,
                          size: 20.sp,
                        ),
                        SizedBox(height: 4.h),
                        Text(
                          l10n.navMap,
                          style: TextStyle(
                            color: currentIndex == 2
                                ? AppColors.primary
                                : AppColors.textSecondary,
                            fontSize: 11.sp,
                            fontWeight: currentIndex == 2
                                ? FontWeight.w600
                                : FontWeight.w400,
                          ),
                        ),
                      ],
                    ),
                  ),
                  GestureDetector(
                    onTap: () => context.read<HomeNavCubit>().changeTab(3),
                    behavior: HitTestBehavior.opaque,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          currentIndex == 3
                              ? Icons.person
                              : Icons.person_outline,
                          color: currentIndex == 3
                              ? AppColors.primary
                              : AppColors.textSecondary,
                          size: 20.sp,
                        ),
                        SizedBox(height: 4.h),
                        Text(
                          l10n.navProfile,
                          style: TextStyle(
                            color: currentIndex == 3
                                ? AppColors.primary
                                : AppColors.textSecondary,
                            fontSize: 11.sp,
                            fontWeight: currentIndex == 3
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
