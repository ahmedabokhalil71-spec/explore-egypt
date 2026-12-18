// ignore_for_file: deprecated_member_use

import 'package:explore_egypt/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AppTextPasswordLabel extends StatelessWidget {
  const AppTextPasswordLabel({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final textTheme = Theme.of(context).textTheme;

    return Text(
      l10n.password,
      style: textTheme.titleSmall?.copyWith(
        fontSize: 13.sp,
        fontWeight: FontWeight.w500,
      ),
    );
  }
}
