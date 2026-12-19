// ignore_for_file: deprecated_member_use

import 'package:explore_egypt/core/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class NotificationPreferencesHeader extends StatelessWidget {
  const NotificationPreferencesHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Text(
      'تفضيلات الإشعارات',
      style: textTheme.titleMedium?.copyWith(
        color: AppColors.textPrimary,
        fontSize: 17.sp,
        fontWeight: FontWeight.bold,
        fontFamily: 'Serif',
      ),
    );
  }
}
