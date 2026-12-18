// ignore_for_file: deprecated_member_use

import 'package:explore_egypt/core/theme/app_colors.dart';
import 'package:explore_egypt/features/notifications/presentation/screens/schedule_reminder_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';

class ScheduleReminderForm extends StatelessWidget {
  const ScheduleReminderForm({super.key});

  @override
  Widget build(BuildContext context) {
    final scope = ScheduleReminderScope.of(context);
    final textTheme = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _buildInputField(
          textTheme: textTheme,
          label: 'عنوان التذكير',
          controller: scope.titleController,
        ),
        Gap(14.h),
        _buildInputField(
          textTheme: textTheme,
          label: 'اختر التاريخ',
          controller: scope.dateController,
          icon: Icons.calendar_today_outlined,
        ),
        Gap(14.h),
        _buildInputField(
          textTheme: textTheme,
          label: 'اختر الوقت',
          controller: scope.timeController,
          icon: Icons.access_time,
        ),
        Gap(14.h),
        _buildInputField(
          textTheme: textTheme,
          label: 'نوع التذكير',
          controller: scope.typeController,
          icon: Icons.notifications_none,
        ),
      ],
    );
  }

  Widget _buildInputField({
    required TextTheme textTheme,
    required String label,
    required TextEditingController controller,
    IconData? icon,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: textTheme.labelMedium?.copyWith(
            color: AppColors.textSecondary,
            fontSize: 12.sp,
            fontWeight: FontWeight.bold,
            fontFamily: 'Serif',
          ),
        ),
        Gap(6.h),
        Container(
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(14.r),
            border: Border.all(color: AppColors.border),
          ),
          child: TextField(
            controller: controller,
            style: textTheme.bodyMedium?.copyWith(
              color: AppColors.textPrimary,
              fontSize: 13.5.sp,
            ),
            decoration: InputDecoration(
              border: InputBorder.none,
              contentPadding: EdgeInsetsDirectional.symmetric(
                horizontal: 14.w,
                vertical: 13.h,
              ),
              suffixIcon: icon != null
                  ? Icon(icon, color: AppColors.primary, size: 20.sp)
                  : null,
            ),
          ),
        ),
      ],
    );
  }
}
