import 'package:explore_egypt/core/theme/app_colors.dart';
import 'package:explore_egypt/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class HomePopularTripsHeader extends StatelessWidget {
  const HomePopularTripsHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final textTheme = Theme.of(context).textTheme;

    return Text(
      l10n.popularTrips,
      style: textTheme.titleMedium?.copyWith(
        color: AppColors.textPrimary,
        fontSize: 17.sp,
        fontWeight: FontWeight.bold,
        fontFamily: 'Serif',
      ),
    );
  }
}
