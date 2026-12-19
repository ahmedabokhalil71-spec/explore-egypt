// ignore_for_file: deprecated_member_use

import 'package:explore_egypt/core/theme/app_colors.dart';
import 'package:explore_egypt/features/notifications/presentation/widget/notification_preferences_header.dart';
import 'package:explore_egypt/features/notifications/presentation/widget/notification_preferences_list.dart';
import 'package:explore_egypt/features/notifications/presentation/widget/notifications_header.dart';
import 'package:explore_egypt/features/notifications/presentation/widget/notifications_list_body.dart';
import 'package:explore_egypt/features/notifications/presentation/widget/schedule_reminder_form.dart';
import 'package:explore_egypt/features/notifications/presentation/widget/schedule_reminder_header.dart';
import 'package:explore_egypt/features/notifications/presentation/widget/schedule_reminder_save_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    Theme.of(context);
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 14.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const NotificationsHeader(),
              Gap(18.h),
              const NotificationsListBody(),
              Gap(24.h),
              const NotificationPreferencesHeader(),
              Gap(12.h),
              const NotificationPreferencesList(),
              Gap(24.h),
              const ScheduleReminderHeader(),
              Gap(12.h),
              const ScheduleReminderForm(),
              Gap(16.h),
              const ScheduleReminderSaveButton(),
              Gap(20.h),
            ],
          ),
        ),
      ),
    );
  }
}
