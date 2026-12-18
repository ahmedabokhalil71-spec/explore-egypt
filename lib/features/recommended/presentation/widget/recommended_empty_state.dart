import 'package:explore_egypt/core/theme/app_colors.dart';
import 'package:explore_egypt/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class RecommendedEmptyState extends StatelessWidget {
  const RecommendedEmptyState({super.key});

  @override
  Widget build(BuildContext context) {
    Theme.of(context);
    final l10n = AppLocalizations.of(context)!;

    return Center(
      child: Text(
        l10n.noDestinationsFound,
        style: TextStyle(
          color: AppColors.textSecondary,
          fontSize: 13.sp,
        ),
      ),
    );
  }
}
