// ignore_for_file: deprecated_member_use

import 'package:explore_egypt/core/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ScheduleReminderHeader extends StatelessWidget {
  const ScheduleReminderHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Text(
      'جدولة تذكير جديد',
      style: textTheme.titleMedium?.copyWith(
        color: AppColors.textPrimary,
        fontSize: 17.sp,
        fontWeight: FontWeight.bold,
        fontFamily: 'Serif',
      ),
    );
  }
}
