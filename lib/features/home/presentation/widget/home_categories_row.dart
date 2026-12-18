import 'package:explore_egypt/core/theme/app_colors.dart';
import 'package:explore_egypt/features/details/presentation/screens/destination_details_screen.dart';
import 'package:explore_egypt/features/recommended/presentation/screens/recommended_screeen.dart';
import 'package:explore_egypt/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class HomeCategoriesRow extends StatelessWidget {
  const HomeCategoriesRow({super.key});

  void _openSearchResults(
    BuildContext context, {
    required String query,
    required String categoryQuery,
  }) {
    final l10n = AppLocalizations.of(context)!;
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => SearchResultsView(
          query: query,
          categoryQuery: categoryQuery,
          onBack: () => Navigator.of(context).maybePop(),
          onDestinationTap: (item) {
            Navigator.of(context).push(
              MaterialPageRoute<void>(
                builder: (_) => item.id == 'karnak'
                    ? const KarnakDetailsScreen()
                    : DestinationDetailsScreen(
                        destinationId: item.id,
                        title: item.titleBuilder(l10n),
                        location: item.cityBuilder(l10n),
                        category: item.categoryLabelBuilder(l10n),
                        rating: item.rating,
                        imageUrl: item.imageUrl,
                      ),
              ),
            );
          },
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final l10n = AppLocalizations.of(context)!;

    return Row(
      children: [
        Expanded(
          child: GestureDetector(
            onTap: () => _openSearchResults(
              context,
              query: l10n.categoryHistory,
              categoryQuery: l10n.categoryHistoricalSites,
            ),
            child: Container(
              margin: EdgeInsetsDirectional.only(end: 8.w),
              padding: EdgeInsets.symmetric(vertical: 14.h),
              decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: BorderRadius.circular(14.r),
                border: Border.all(color: AppColors.border),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.account_balance_outlined,
                    color: AppColors.primary,
                    size: 20.sp,
                  ),
                  SizedBox(height: 6.h),
                  Text(
                    l10n.categoryHistory,
                    style: textTheme.bodySmall?.copyWith(
                      color: AppColors.textPrimary,
                      fontSize: 11.sp,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        Expanded(
          child: GestureDetector(
            onTap: () => _openSearchResults(
              context,
              query: l10n.categoryBeaches,
              categoryQuery: l10n.categoryBeaches,
            ),
            child: Container(
              margin: EdgeInsetsDirectional.only(end: 8.w),
              padding: EdgeInsets.symmetric(vertical: 14.h),
              decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: BorderRadius.circular(14.r),
                border: Border.all(color: AppColors.border),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.beach_access_outlined,
                    color: AppColors.primary,
                    size: 20.sp,
                  ),
                  SizedBox(height: 6.h),
                  Text(
                    l10n.categoryBeaches,
                    style: textTheme.bodySmall?.copyWith(
                      color: AppColors.textPrimary,
                      fontSize: 11.sp,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        Expanded(
          child: GestureDetector(
            onTap: () => _openSearchResults(
              context,
              query: l10n.categoryMuseums,
              categoryQuery: l10n.categoryMuseums,
            ),
            child: Container(
              margin: EdgeInsetsDirectional.only(end: 8.w),
              padding: EdgeInsets.symmetric(vertical: 14.h),
              decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: BorderRadius.circular(14.r),
                border: Border.all(color: AppColors.border),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.museum_outlined,
                    color: AppColors.primary,
                    size: 20.sp,
                  ),
                  SizedBox(height: 6.h),
                  Text(
                    l10n.categoryMuseums,
                    style: textTheme.bodySmall?.copyWith(
                      color: AppColors.textPrimary,
                      fontSize: 11.sp,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        Expanded(
          child: GestureDetector(
            onTap: () => _openSearchResults(
              context,
              query: l10n.categoryNature,
              categoryQuery: l10n.categoryNature,
            ),
            child: Container(
              padding: EdgeInsets.symmetric(vertical: 14.h),
              decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: BorderRadius.circular(14.r),
                border: Border.all(color: AppColors.border),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.terrain_outlined,
                    color: AppColors.primary,
                    size: 20.sp,
                  ),
                  SizedBox(height: 6.h),
                  Text(
                    l10n.categoryNature,
                    style: textTheme.bodySmall?.copyWith(
                      color: AppColors.textPrimary,
                      fontSize: 11.sp,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
