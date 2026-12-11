import 'package:explore_egypt/core/theme/app_colors.dart';
import 'package:explore_egypt/core/theme/app_theme.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const NotificationsApp());
}

class NotificationsApp extends StatelessWidget {
  const NotificationsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'الإشعارات - AR 18',
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: AppColors.isLightMode ? ThemeMode.light : ThemeMode.dark,
      home: const Directionality(
        textDirection: TextDirection.rtl,
        child: NotificationsScreen(),
      ),
    );
  }
}

enum NotificationGroup { today, yesterday, earlierThisWeek }

enum NotificationIconType { ticket, alert, landmark, welcome }

class NotificationItem {
  final String id;
  final String title;
  final String body;
  final String timeLabel;
  final NotificationGroup group;
  final NotificationIconType iconType;
  bool isUnread;

  NotificationItem({
    required this.id,
    required this.title,
    required this.body,
    required this.timeLabel,
    required this.group,
    required this.iconType,
    this.isUnread = false,
  });
}

class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({super.key});

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  final List<NotificationItem> _notifications = [
    NotificationItem(
      id: '1',
      title: 'تذكير بالحجز',
      body: 'تبدأ جولتك الخاصة في هضبة الجيزة غداً الساعة 08:00 صباحاً.',
      timeLabel: 'منذ ساعتين',
      group: NotificationGroup.today,
      iconType: NotificationIconType.ticket,
      isUnread: true,
    ),
    NotificationItem(
      id: '2',
      title: 'تحديث الرحلة',
      body: 'تم نقل موعد إقلاع فلوكة النيل إلى مرسى كورنيش أسوان رقم 2.',
      timeLabel: 'منذ 5 ساعات',
      group: NotificationGroup.today,
      iconType: NotificationIconType.alert,
      isUnread: true,
    ),
    NotificationItem(
      id: '3',
      title: 'زيارة مسائية في الكرنك',
      body: 'تتوفر الآن مواعيد جديدة لعرض الصوت والضوء لهذا الأسبوع.',
      timeLabel: 'أمس • 18:30',
      group: NotificationGroup.yesterday,
      iconType: NotificationIconType.landmark,
      isUnread: false,
    ),
    NotificationItem(
      id: '4',
      title: 'أهلاً بك في استكشف مصر',
      body: 'ملفك الشخصي جاهز، ابدأ بحفظ وجهاتك المفضلة الآن.',
      timeLabel: 'منذ 5 أيام',
      group: NotificationGroup.earlierThisWeek,
      iconType: NotificationIconType.welcome,
      isUnread: false,
    ),
  ];

  static const Color goldColor = Color(0xFFD4AF37);
  static Color get unreadCardBg => AppColors.primary.withValues(alpha: 0.12);
  static Color get readCardBg => AppColors.surface;
  static Color get unreadBorderColor =>
      AppColors.primary.withValues(alpha: 0.65);
  static Color get readBorderColor => AppColors.border;

  void _markAllAsRead() {
    setState(() {
      for (final item in _notifications) {
        item.isUnread = false;
      }
    });
  }

  void _toggleOrReadItem(NotificationItem item) {
    setState(() {
      item.isUnread = false;
    });
  }

  IconData _getIcon(NotificationIconType type) {
    switch (type) {
      case NotificationIconType.ticket:
        return Icons.confirmation_number_outlined;
      case NotificationIconType.alert:
        return Icons.notifications_none;
      case NotificationIconType.landmark:
        return Icons.account_balance_outlined;
      case NotificationIconType.welcome:
        return Icons.explore_outlined;
    }
  }

  List<NotificationItem> _itemsForGroup(NotificationGroup group) {
    return _notifications.where((item) => item.group == group).toList();
  }

  Widget _buildGroupSection(String heading, NotificationGroup group) {
    final items = _itemsForGroup(group);
    if (items.isEmpty) return const SizedBox.shrink();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: const EdgeInsets.only(bottom: 10),
          child: Text(
            heading,
            style: TextStyle(
              fontSize: 12.5,
              fontWeight: FontWeight.w700,
              color: AppColors.textSecondary,
            ),
          ),
        ),
        ...items.map((item) => _buildNotificationCard(item)),
        const SizedBox(height: 10),
      ],
    );
  }

  Widget _buildNotificationCard(NotificationItem item) {
    final bool unread = item.isUnread;

    return GestureDetector(
      onTap: () => _toggleOrReadItem(item),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: unread ? unreadCardBg : readCardBg,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(
            color: unread ? unreadBorderColor : readBorderColor,
            width: unread ? 1.2 : 1.0,
          ),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // أيقونة الإشعار الدائرية في اليمين
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: unread
                    ? goldColor.withOpacity(0.16)
                    : AppColors.surfaceElevated,
                shape: BoxShape.circle,
                border: Border.all(
                  color: unread
                      ? goldColor.withOpacity(0.45)
                      : AppColors.border,
                ),
              ),
              child: Icon(
                _getIcon(item.iconType),
                size: 18,
                color: unread ? goldColor : AppColors.textSecondary,
              ),
            ),

            const SizedBox(width: 12),

            // النصوص والوقت
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          item.title,
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                            color: AppColors.textPrimary,
                          ),
                        ),
                      ),
                      if (unread)
                        Container(
                          width: 8,
                          height: 8,
                          margin: const EdgeInsets.only(top: 2, right: 6),
                          decoration: const BoxDecoration(
                            color: goldColor,
                            shape: BoxShape.circle,
                          ),
                        ),
                    ],
                  ),
                  const SizedBox(height: 5),
                  Text(
                    item.body,
                    style: TextStyle(
                      fontSize: 12.5,
                      height: 1.45,
                      color: AppColors.textSecondary,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    item.timeLabel,
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w500,
                      color: unread
                          ? AppColors.primaryLight
                          : AppColors.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 760),
            child: ListView(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 20),
              children: [
                // الهيدر العلوي: زر (تحديد الكل كمقروء) + عنوان (الإشعارات) + زر الرجوع
                Row(
                  children: [
                    Expanded(
                      child: Align(
                        alignment: AlignmentDirectional.centerStart,
                        child: InkWell(
                          onTap: _markAllAsRead,
                          borderRadius: BorderRadius.circular(8),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 6,
                              vertical: 4,
                            ),
                            child: Text(
                              'تحديد الكل كمقروء',
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                                color: AppColors.primary,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      'الإشعارات',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: AppColors.textPrimary,
                      ),
                    ),
                    const SizedBox(width: 8),
                    InkWell(
                      onTap: () {
                        if (Navigator.canPop(context)) {
                          Navigator.pop(context);
                        }
                      },
                      borderRadius: BorderRadius.circular(50),
                      child: Container(
                        width: 36,
                        height: 36,
                        decoration: BoxDecoration(
                          color: AppColors.surfaceElevated,
                          shape: BoxShape.circle,
                          border: Border.all(color: AppColors.border),
                        ),
                        child: Icon(
                          Icons.arrow_forward,
                          size: 18,
                          color: AppColors.textPrimary,
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 18),

                _buildGroupSection('اليوم', NotificationGroup.today),
                _buildGroupSection('أمس', NotificationGroup.yesterday),
                _buildGroupSection(
                  'في وقت سابق هذا الأسبوع',
                  NotificationGroup.earlierThisWeek,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
