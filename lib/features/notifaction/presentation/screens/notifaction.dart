// ignore_for_file: deprecated_member_use

import 'package:explore_egypt/core/theme/app_colors.dart';
import 'package:explore_egypt/features/notifaction/presentation/widget/notifications_header.dart';
import 'package:explore_egypt/features/notifaction/presentation/widget/notifications_list_body.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';

class NotificationsListScope extends InheritedWidget {
  const NotificationsListScope({
    super.key,
    required this.unreadIds,
    required this.onMarkAllRead,
    required this.onMarkRead,
    required super.child,
  });

  final Set<String> unreadIds;
  final VoidCallback onMarkAllRead;
  final ValueChanged<String> onMarkRead;

  static NotificationsListScope of(BuildContext context) {
    final scope = context
        .dependOnInheritedWidgetOfExactType<NotificationsListScope>();
    assert(scope != null, 'No NotificationsListScope found in context');
    return scope!;
  }

  @override
  bool updateShouldNotify(NotificationsListScope oldWidget) {
    return oldWidget.unreadIds.length != unreadIds.length ||
        !oldWidget.unreadIds.containsAll(unreadIds);
  }
}

class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({super.key});

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  Set<String> _unreadIds = {'1', '2'};

  void _markAllAsRead() {
    if (_unreadIds.isEmpty) return;
    setState(() => _unreadIds = <String>{});
  }

  void _markAsRead(String id) {
    if (!_unreadIds.contains(id)) return;
    setState(() => _unreadIds = {..._unreadIds}..remove(id));
  }

  @override
  Widget build(BuildContext context) {
    Theme.of(context);
    return NotificationsListScope(
      unreadIds: _unreadIds,
      onMarkAllRead: _markAllAsRead,
      onMarkRead: _markAsRead,
      child: Scaffold(
        backgroundColor: AppColors.background,
        body: SafeArea(
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 760),
              child: SingleChildScrollView(
                padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 16.h),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const NotificationsHeader(),
                    Gap(18.h),
                    const NotificationsListBody(),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
