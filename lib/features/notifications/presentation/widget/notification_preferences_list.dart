// ignore_for_file: deprecated_member_use

import 'package:explore_egypt/core/theme/app_colors.dart';
import 'package:explore_egypt/features/notifications/presentation/cubit/notifications_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';

class NotificationPreferencesList extends StatelessWidget {
  const NotificationPreferencesList({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return BlocBuilder<NotificationsCubit, NotificationsState>(
      builder: (context, state) {
        final cubit = context.read<NotificationsCubit>();

        return Column(
          children: [
            _buildPreferenceTile(
              textTheme: textTheme,
              title: 'الإشعارات الفورية',
              subtitle: 'تنبيهات فورية لأحدث العروض والرحلات',
              value: state.instantAlerts,
              onChanged: cubit.toggleInstantAlerts,
            ),
            Gap(12.h),
            _buildPreferenceTile(
              textTheme: textTheme,
              title: 'تذكيرات الرحلات',
              subtitle: 'تنبيهات بمواعيد الحجوزات والجولات القادمة',
              value: state.tripReminders,
              onChanged: cubit.toggleTripReminders,
            ),
            Gap(12.h),
            _buildPreferenceTile(
              textTheme: textTheme,
              title: 'تحديثات الحجوزات',
              subtitle: 'إشعارات عند تأكيد أو تعديل أي حجز',
              value: state.bookingUpdates,
              onChanged: cubit.toggleBookingUpdates,
            ),
            Gap(12.h),
            _buildPreferenceTile(
              textTheme: textTheme,
              title: 'الإشعارات الترويجية',
              subtitle: 'عروض موسمية وخصومات حصرية',
              value: state.promotionalOffers,
              onChanged: cubit.togglePromotionalOffers,
            ),
          ],
        );
      },
    );
  }

  Widget _buildPreferenceTile({
    required TextTheme textTheme,
    required String title,
    required String subtitle,
    required bool value,
    required ValueChanged<bool> onChanged,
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
            onChanged: onChanged,
            activeThumbColor: AppColors.black,
            activeTrackColor: AppColors.primary,
          ),
        ],
      ),
    );
  }
}
