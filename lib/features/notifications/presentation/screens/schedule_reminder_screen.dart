import 'package:explore_egypt/core/theme/app_colors.dart';
import 'package:explore_egypt/features/notifications/presentation/cubit/notifications_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ScheduleReminderScreen extends StatefulWidget {
  const ScheduleReminderScreen({super.key});

  @override
  State<ScheduleReminderScreen> createState() => _ScheduleReminderScreenState();
}

class _ScheduleReminderScreenState extends State<ScheduleReminderScreen> {
  late final TextEditingController _titleController;
  late final TextEditingController _dateController;
  late final TextEditingController _timeController;
  late final TextEditingController _typeController;

  @override
  void initState() {
    super.initState();
    final state = context.read<NotificationsCubit>().state;
    _titleController = TextEditingController(text: state.reminderTitle);
    _dateController = TextEditingController(text: state.reminderDate);
    _timeController = TextEditingController(text: state.reminderTime);
    _typeController = TextEditingController(text: state.reminderType);
  }

  @override
  void dispose() {
    _titleController.dispose();
    _dateController.dispose();
    _timeController.dispose();
    _typeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        title: Text(
          'جدولة تذكير',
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
      body: Padding(
        padding: EdgeInsets.all(16.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _ReminderInputField(
              label: 'عنوان التذكير',
              controller: _titleController,
            ),
            SizedBox(height: 14.h),
            _ReminderInputField(
              label: 'اختر التاريخ',
              controller: _dateController,
              icon: Icons.calendar_today_outlined,
            ),
            SizedBox(height: 14.h),
            _ReminderInputField(
              label: 'اختر الوقت',
              controller: _timeController,
              icon: Icons.access_time,
            ),
            SizedBox(height: 14.h),
            _ReminderInputField(
              label: 'نوع التذكير',
              controller: _typeController,
              icon: Icons.notifications_none,
            ),
            const Spacer(),
            ElevatedButton(
              onPressed: () {
                context.read<NotificationsCubit>().updateReminder(
                      title: _titleController.text,
                      date: _dateController.text,
                      time: _timeController.text,
                      type: _typeController.text,
                    );
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('تم حفظ التذكرة بنجاح')),
                );
                Navigator.of(context).pop();
              },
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
                  color: Colors.black,
                  fontSize: 15.sp,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ReminderInputField extends StatelessWidget {
  const _ReminderInputField({
    required this.label,
    required this.controller,
    this.icon,
  });

  final String label;
  final TextEditingController controller;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            color: AppColors.textSecondary,
            fontSize: 12.sp,
            fontWeight: FontWeight.w600,
          ),
        ),
        SizedBox(height: 6.h),
        Container(
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(14.r),
            border: Border.all(color: AppColors.border),
          ),
          child: TextField(
            controller: controller,
            style: TextStyle(
              color: AppColors.textPrimary,
              fontSize: 13.5.sp,
            ),
            decoration: InputDecoration(
              border: InputBorder.none,
              contentPadding: EdgeInsets.symmetric(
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
