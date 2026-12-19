// ignore_for_file: deprecated_member_use

import 'package:explore_egypt/core/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';

class NotificationPreferencesList extends StatelessWidget {
  const NotificationPreferencesList({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Column(
      children: [
        _buildPreferenceTile(
          textTheme: textTheme,
          title: 'الإشعارات الفورية',
          subtitle: 'تنبيهات فورية لأحدث العروض والرحلات',
          value: true,
        ),
        Gap(12.h),
        _buildPreferenceTile(
          textTheme: textTheme,
          title: 'تذكيرات الرحلات',
          subtitle: 'تنبيهات بمواعيد الحجوزات والجولات القادمة',
          value: true,
        ),
        Gap(12.h),
        _buildPreferenceTile(
          textTheme: textTheme,
          title: 'تحديثات الحجوزات',
          subtitle: 'إشعارات عند تأكيد أو تعديل أي حجز',
          value: true,
        ),
        Gap(12.h),
        _buildPreferenceTile(
          textTheme: textTheme,
          title: 'الإشعارات الترويجية',
          subtitle: 'عروض موسمية وخصومات حصرية',
          value: false,
        ),
      ],
    );
  }

  Widget _buildPreferenceTile({
    required TextTheme textTheme,
    required String title,
    required String subtitle,
    required bool value,
  }) {
    return Container(
      padding: EdgeInsetsDirectional.symmetric(
        horizontal: 14.w,
        vertical: 12.h,
      ),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: textTheme.bodyMedium?.copyWith(
                    color: AppColors.textPrimary,
                    fontSize: 14.sp,
                    fontWeight: FontWeight.bold,
                    fontFamily: 'Serif',
                  ),
                ),
                Gap(3.h),
                Text(
                  subtitle,
                  style: textTheme.bodySmall?.copyWith(
                    color: AppColors.textSecondary,
                    fontSize: 11.5.sp,
                  ),
                ),
              ],
            ),
          ),
          Gap(10.w),
          Switch(
            value: value,
            onChanged: (_) {},
            activeThumbColor: AppColors.black,
            activeTrackColor: AppColors.primary,
          ),
        ],
      ),
    );
  }
}
