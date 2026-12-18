import 'package:explore_egypt/core/theme/app_colors.dart';
import 'package:explore_egypt/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';

class DestinationAboutSection extends StatelessWidget {
  const DestinationAboutSection({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final textTheme = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          l10n.destinationAbout,
          style: textTheme.titleMedium?.copyWith(
            color: AppColors.textPrimary,
            fontWeight: FontWeight.bold,
            fontFamily: 'Serif',
          ),
        ),
        Gap(8.h),
        Text(
          l10n.destinationKarnakDescription,
          style: textTheme.bodyMedium?.copyWith(
            color: AppColors.textSecondary,
            fontSize: 13.5.sp,
            height: 1.65,
          ),
        ),
      ],
    );
  }
}
