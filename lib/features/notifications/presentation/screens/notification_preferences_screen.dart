// ignore_for_file: deprecated_member_use

import 'package:explore_egypt/core/theme/app_colors.dart';
import 'package:explore_egypt/features/notifications/presentation/cubit/notifications_cubit.dart';
import 'package:explore_egypt/features/notifications/presentation/widget/notification_preferences_header.dart';
import 'package:explore_egypt/features/notifications/presentation/widget/notification_preferences_list.dart';
import 'package:explore_egypt/features/notifications/presentation/widget/schedule_reminder_action_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';

class NotificationPreferencesScreen extends StatelessWidget {
  const NotificationPreferencesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    Theme.of(context);
    return BlocProvider(
      create: (_) => NotificationsCubit(),
      child: Scaffold(
        backgroundColor: AppColors.background,
        body: SafeArea(
          child: SingleChildScrollView(
            padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 14.h),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const NotificationPreferencesHeader(),
                Gap(20.h),
                const NotificationPreferencesList(),
                Gap(24.h),
                const ScheduleReminderActionButton(),
                Gap(16.h),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
