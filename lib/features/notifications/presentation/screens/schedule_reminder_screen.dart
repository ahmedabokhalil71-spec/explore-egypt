// ignore_for_file: deprecated_member_use

import 'package:explore_egypt/core/theme/app_colors.dart';
import 'package:explore_egypt/features/notifications/presentation/cubit/notifications_cubit.dart';
import 'package:explore_egypt/features/notifications/presentation/widget/schedule_reminder_form.dart';
import 'package:explore_egypt/features/notifications/presentation/widget/schedule_reminder_header.dart';
import 'package:explore_egypt/features/notifications/presentation/widget/schedule_reminder_save_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';

class ScheduleReminderScope extends InheritedWidget {
  const ScheduleReminderScope({
    super.key,
    required this.titleController,
    required this.dateController,
    required this.timeController,
    required this.typeController,
    required this.onSave,
    required super.child,
  });

  final TextEditingController titleController;
  final TextEditingController dateController;
  final TextEditingController timeController;
  final TextEditingController typeController;
  final VoidCallback onSave;

  static ScheduleReminderScope of(BuildContext context) {
    final scope = context
        .dependOnInheritedWidgetOfExactType<ScheduleReminderScope>();
    assert(scope != null, 'No ScheduleReminderScope found in context');
    return scope!;
  }

  @override
  bool updateShouldNotify(ScheduleReminderScope oldWidget) {
    return oldWidget.titleController != titleController ||
        oldWidget.dateController != dateController ||
        oldWidget.timeController != timeController ||
        oldWidget.typeController != typeController ||
        oldWidget.onSave != onSave;
  }
}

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

  void _saveReminder() {
    context.read<NotificationsCubit>().updateReminder(
      title: _titleController.text,
      date: _dateController.text,
      time: _timeController.text,
      type: _typeController.text,
    );
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('ØªÙ… Ø­ÙØ¸ Ø§Ù„ØªØ°ÙƒØ±Ø© Ø¨Ù†Ø¬Ø§Ø­')),
    );
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    Theme.of(context);
    return ScheduleReminderScope(
      titleController: _titleController,
      dateController: _dateController,
      timeController: _timeController,
      typeController: _typeController,
      onSave: _saveReminder,
      child: Scaffold(
        backgroundColor: AppColors.background,
        body: SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 14.h),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const ScheduleReminderHeader(),
                Gap(20.h),
                const Expanded(
                  child: SingleChildScrollView(child: ScheduleReminderForm()),
                ),
                Gap(16.h),
                const ScheduleReminderSaveButton(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
