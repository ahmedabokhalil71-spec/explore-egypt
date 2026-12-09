import 'package:explore_egypt/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AppTextHeading extends StatelessWidget {
  const AppTextHeading({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final textTheme = Theme.of(context).textTheme;

    return Text(
      l10n.welcomeBack,
      style: textTheme.titleLarge?.copyWith(
        fontSize: 28.sp,
        fontWeight: FontWeight.bold,
      ),
    );
  }
}
