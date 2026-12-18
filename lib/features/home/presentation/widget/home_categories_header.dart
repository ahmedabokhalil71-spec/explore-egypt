import 'package:explore_egypt/core/theme/app_colors.dart';
import 'package:explore_egypt/features/categories/presentation/screens/categories_screen.dart';
import 'package:explore_egypt/features/details/presentation/screens/destination_details_screen.dart';
import 'package:explore_egypt/features/recommended/presentation/screens/recommended_screeen.dart';
import 'package:explore_egypt/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class HomeCategoriesHeader extends StatelessWidget {
  const HomeCategoriesHeader({super.key});

  void _openCategories(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => CategoriesView(
          showBottomBar: false,
          onCategoryTap: (categoryType) {
            final categoryLabel = switch (categoryType) {
              ExperienceCategoryType.historical => l10n.categoryHistoricalSites,
              ExperienceCategoryType.beaches => l10n.categoryBeaches,
              ExperienceCategoryType.museums => l10n.categoryMuseums,
              ExperienceCategoryType.nature => l10n.categoryNature,
              ExperienceCategoryType.adventures => l10n.categoryAdventures,
              ExperienceCategoryType.cities => l10n.categoryCities,
            };
            Navigator.of(context).push(
              MaterialPageRoute<void>(
                builder: (_) => SearchResultsView(
                  query: categoryLabel,
                  categoryQuery: categoryLabel,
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
          },
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final textTheme = Theme.of(context).textTheme;

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        GestureDetector(
          onTap: () => _openCategories(context),
          behavior: HitTestBehavior.opaque,
          child: Text(
            l10n.categories,
            style: textTheme.titleMedium?.copyWith(
              color: AppColors.textPrimary,
              fontSize: 17.sp,
              fontWeight: FontWeight.bold,
              fontFamily: 'Serif',
            ),
          ),
        ),
        GestureDetector(
          onTap: () => _openCategories(context),
          child: Text(
            l10n.seeAll,
            style: textTheme.bodySmall?.copyWith(
              color: AppColors.textSecondary,
              fontSize: 12.sp,
            ),
          ),
        ),
      ],
    );
  }
}
