// ignore_for_file: deprecated_member_use

import 'package:explore_egypt/core/theme/app_colors.dart';
import 'package:explore_egypt/features/notifications/presentation/screens/schedule_reminder_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ScheduleReminderSaveButton extends StatelessWidget {
  const ScheduleReminderSaveButton({super.key});

  @override
  Widget build(BuildContext context) {
    final scope = ScheduleReminderScope.of(context);

    return ElevatedButton(
      onPressed: scope.onSave,
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.primary,
        padding: EdgeInsets.symmetric(vertical: 14.h),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(14.r),
        ),
      ),
      child: Text(
        'حفظ التذكرة',
        style: TextStyle(
          color: AppColors.black,
          fontSize: 15.sp,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
