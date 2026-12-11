import 'package:explore_egypt/core/theme/app_colors.dart';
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
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: AppColors.background,
      ),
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
  static const Color unreadCardBg = Color(0xFF211E16);
  static const Color readCardBg = Color(0xFF1B1F27);
  static const Color unreadBorderColor = Color(0xFF9C7D2B);
  static const Color readBorderColor = Color(0xFF2C323E);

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
            style: const TextStyle(
              fontSize: 12.5,
              fontWeight: FontWeight.w700,
              color: Color(0xFFB8BECD),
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
                    : const Color(0xFF262C38),
                shape: BoxShape.circle,
                border: Border.all(
                  color: unread
                      ? goldColor.withOpacity(0.45)
                      : const Color(0xFF343B4B),
                ),
              ),
              child: Icon(
                _getIcon(item.iconType),
                size: 18,
                color: unread ? goldColor : const Color(0xFF9EA6B8),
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
                          style: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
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
                    style: const TextStyle(
                      fontSize: 12.5,
                      height: 1.45,
                      color: Color(0xFFD0D5E0),
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    item.timeLabel,
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w500,
                      color: unread
                          ? const Color(0xFFBBA052)
                          : const Color(0xFF8B92A2),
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
                          child: const Padding(
                            padding: EdgeInsets.symmetric(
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
                                color: goldColor,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    const Text(
                      'الإشعارات',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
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
                          color: const Color(0xFF222731),
                          shape: BoxShape.circle,
                          border: Border.all(color: const Color(0xFF323846)),
                        ),
                        child: const Icon(
                          Icons.arrow_forward,
                          size: 18,
                          color: Colors.white,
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
