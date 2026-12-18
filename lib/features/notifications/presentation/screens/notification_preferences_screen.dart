import 'package:explore_egypt/core/theme/app_colors.dart';
import 'package:explore_egypt/features/notifications/presentation/cubit/notifications_cubit.dart';
import 'package:explore_egypt/features/notifications/presentation/screens/schedule_reminder_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class NotificationPreferencesScreen extends StatelessWidget {
  const NotificationPreferencesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => NotificationsCubit(),
      child: Scaffold(
        backgroundColor: AppColors.background,
        appBar: AppBar(
          backgroundColor: AppColors.background,
          elevation: 0,
          title: Text(
            'تفضيلات الإشعارات',
            style: TextStyle(
              color: AppColors.textPrimary,
              fontSize: 18.sp,
              fontWeight: FontWeight.w700,
            ),
          ),
          centerTitle: true,
          leading: IconButton(
            icon: Icon(Icons.arrow_back, color: AppColors.textPrimary),
            onPressed: () => Navigator.of(context).pop(),
          ),
        ),
        body: BlocBuilder<NotificationsCubit, NotificationsState>(
          builder: (context, state) {
            final cubit = context.read<NotificationsCubit>();
            return ListView(
              padding: EdgeInsets.all(16.w),
              children: [
                _PreferenceSwitchTile(
                  title: 'الإشعارات الفورية',
                  subtitle: 'تنبيهات فورية لأحدث العروض والرحلات',
                  value: state.instantAlerts,
                  onChanged: cubit.toggleInstantAlerts,
                ),
                SizedBox(height: 12.h),
                _PreferenceSwitchTile(
                  title: 'تذكيرات الرحلات',
                  subtitle: 'تنبيهات بمواعيد الحجوزات والجولات القادمة',
                  value: state.tripReminders,
                  onChanged: cubit.toggleTripReminders,
                ),
                SizedBox(height: 12.h),
                _PreferenceSwitchTile(
                  title: 'تحديثات الحجوزات',
                  subtitle: 'إشعارات عند تأكيد أو تعديل أي حجز',
                  value: state.bookingUpdates,
                  onChanged: cubit.toggleBookingUpdates,
                ),
                SizedBox(height: 12.h),
                _PreferenceSwitchTile(
                  title: 'الإشعارات الترويجية',
                  subtitle: 'عروض موسمية وخصومات حصرية',
                  value: state.promotionalOffers,
                  onChanged: cubit.togglePromotionalOffers,
                ),
                SizedBox(height: 24.h),
                OutlinedButton.icon(
                  onPressed: () {
                    Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (_) => BlocProvider.value(
                          value: cubit,
                          child: const ScheduleReminderScreen(),
                        ),
                      ),
                    );
                  },
                  icon: Icon(
                    Icons.alarm_add,
                    color: AppColors.primary,
                    size: 20.sp,
                  ),
                  label: Text(
                    'جدولة تذكير جديد',
                    style: TextStyle(
                      color: AppColors.primary,
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  style: OutlinedButton.styleFrom(
                    side: BorderSide(color: AppColors.primary),
                    padding: EdgeInsets.symmetric(vertical: 13.h),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14.r),
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

class _PreferenceSwitchTile extends StatelessWidget {
  const _PreferenceSwitchTile({
    required this.title,
    required this.subtitle,
    required this.value,
    required this.onChanged,
  });

  final String title;
  final String subtitle;
  final bool value;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 12.h),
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
                  style: TextStyle(
                    color: AppColors.textPrimary,
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                SizedBox(height: 3.h),
                Text(
                  subtitle,
                  style: TextStyle(
                    color: AppColors.textSecondary,
                    fontSize: 11.5.sp,
                  ),
                ),
              ],
            ),
          ),
          Switch(
            value: value,
            onChanged: onChanged,
            activeThumbColor: Colors.black,
            activeTrackColor: AppColors.primary,
          ),
        ],
      ),
    );
  }
}
