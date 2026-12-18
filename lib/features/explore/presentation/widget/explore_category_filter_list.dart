import 'package:explore_egypt/core/theme/app_colors.dart';
import 'package:explore_egypt/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';

class ExploreCategoryFilterList extends StatelessWidget {
  const ExploreCategoryFilterList({super.key});

  @override
  Widget build(BuildContext context) {
    Theme.of(context);
    final l10n = AppLocalizations.of(context)!;

    return SizedBox(
      height: 36.h,
      child: ListView(
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        children: [
          _CategoryChip(label: l10n.categoryAll, isSelected: true),
          Gap(10.w),
          _CategoryChip(label: l10n.categoryHistory, isSelected: false),
          Gap(10.w),
          _CategoryChip(label: l10n.categoryBeaches, isSelected: false),
          Gap(10.w),
          _CategoryChip(label: l10n.categoryMuseums, isSelected: false),
          Gap(10.w),
          _CategoryChip(label: l10n.categoryNature, isSelected: false),
        ],
      ),
    );
  }
}

class _CategoryChip extends StatelessWidget {
  final String label;
  final bool isSelected;

  const _CategoryChip({required this.label, required this.isSelected});

  @override
  Widget build(BuildContext context) {
    Theme.of(context);
    return Container(
      padding: EdgeInsetsDirectional.symmetric(horizontal: 18.w),
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: isSelected ? AppColors.primary : AppColors.surface,
        borderRadius: BorderRadius.circular(20.r),
        border: Border.all(
          color: isSelected ? AppColors.primary : AppColors.border,
        ),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: isSelected ? AppColors.background : AppColors.textSecondary,
          fontSize: 12.sp,
          fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
        ),
      ),
    );
  }
}
