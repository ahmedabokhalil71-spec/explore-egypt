import 'package:explore_egypt/core/theme/app_colors.dart';
import 'package:explore_egypt/features/recommended/presentation/screens/recommended_screeen.dart';
import 'package:explore_egypt/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class HomeSectionHeader extends StatelessWidget {
  const HomeSectionHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final textTheme = Theme.of(context).textTheme;

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          l10n.featured,
          style: textTheme.titleMedium?.copyWith(
            color: AppColors.textPrimary,
            fontSize: 17.sp,
            fontWeight: FontWeight.bold,
            fontFamily: 'Serif',
          ),
        ),
        GestureDetector(
          onTap: () {
            Navigator.of(context).push(
              MaterialPageRoute<void>(
                builder: (_) => SearchResultsView(
                  query: l10n.editorsPick,
                  onBack: () => Navigator.of(context).maybePop(),
                  onDestinationTap: (_) {},
                ),
              ),
            );
          },
          child: Text(
            l10n.editorsPick,
            style: textTheme.bodySmall?.copyWith(
              color: AppColors.primaryLight,
              fontSize: 12.sp,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ],
    );
  }
}
