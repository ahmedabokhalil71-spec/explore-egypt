// ignore_for_file: deprecated_member_use

import 'package:explore_egypt/core/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';

class NotificationsListBody extends StatelessWidget {
  const NotificationsListBody({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _buildGroupHeader(textTheme: textTheme, title: 'اليوم'),
        Gap(10.h),
        _buildNotificationCard(
          textTheme: textTheme,
          title: 'تذكير بالحجز',
          body: 'تبدأ جولتك الخاصة في هضبة الجيزة غداً الساعة 08:00 صباحاً.',
          timeLabel: 'منذ ساعتين',
          icon: Icons.confirmation_number_outlined,
          isUnread: true,
        ),
        Gap(12.h),
        _buildNotificationCard(
          textTheme: textTheme,
          title: 'تحديث الرحلة',
          body: 'تم نقل موعد إقلاع فلوكة النيل إلى مرسى كورنيش أسوان رقم 2.',
          timeLabel: 'منذ 5 ساعات',
          icon: Icons.notifications_none,
          isUnread: true,
        ),
        Gap(20.h),
        _buildGroupHeader(textTheme: textTheme, title: 'أمس'),
        Gap(10.h),
        _buildNotificationCard(
          textTheme: textTheme,
          title: 'زيارة مسائية في الكرنك',
          body: 'تتوفر الآن مواعيد جديدة لعرض الصوت والضوء لهذا الأسبوع.',
          timeLabel: 'أمس • 18:30',
          icon: Icons.account_balance_outlined,
          isUnread: false,
        ),
        Gap(20.h),
        _buildGroupHeader(
          textTheme: textTheme,
          title: 'في وقت سابق هذا الأسبوع',
        ),
        Gap(10.h),
        _buildNotificationCard(
          textTheme: textTheme,
          title: 'أهلاً بك في استكشف مصر',
          body: 'ملفك الشخصي جاهز، ابدأ بحفظ وجهاتك المفضلة الآن.',
          timeLabel: 'منذ 5 أيام',
          icon: Icons.explore_outlined,
          isUnread: false,
        ),
      ],
    );
  }

  Widget _buildGroupHeader({
    required TextTheme textTheme,
    required String title,
  }) {
    return Text(
      title,
      style: textTheme.labelLarge?.copyWith(
        fontSize: 13.sp,
        fontWeight: FontWeight.bold,
        fontFamily: 'Serif',
        color: AppColors.textSecondary,
      ),
    );
  }

  Widget _buildNotificationCard({
    required TextTheme textTheme,
    required String title,
    required String body,
    required String timeLabel,
    required IconData icon,
    required bool isUnread,
  }) {
    return Container(
      padding: EdgeInsets.all(14.r),
      decoration: BoxDecoration(
        color: isUnread
            ? AppColors.primary.withValues(alpha: 0.12)
            : AppColors.surface,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(
          color: isUnread
              ? AppColors.primary.withValues(alpha: 0.65)
              : AppColors.border,
          width: isUnread ? 1.2 : 1.0,
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 36.r,
            height: 36.r,
            decoration: BoxDecoration(
              color: isUnread
                  ? AppColors.primary.withValues(alpha: 0.16)
                  : AppColors.surfaceElevated,
              shape: BoxShape.circle,
              border: Border.all(
                color: isUnread
                    ? AppColors.primary.withValues(alpha: 0.45)
                    : AppColors.border,
              ),
            ),
            child: Icon(
              icon,
              size: 18.sp,
              color: isUnread ? AppColors.primary : AppColors.textSecondary,
            ),
          ),
          Gap(12.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        title,
                        style: textTheme.bodyMedium?.copyWith(
                          fontSize: 14.sp,
                          fontWeight: FontWeight.bold,
                          fontFamily: 'Serif',
                          color: AppColors.textPrimary,
                        ),
                      ),
                    ),
                    if (isUnread)
                      Container(
                        width: 8.r,
                        height: 8.r,
                        margin: EdgeInsetsDirectional.only(
                          top: 2.h,
                          start: 6.w,
                        ),
                        decoration: const BoxDecoration(
                          color: AppColors.primary,
                          shape: BoxShape.circle,
                        ),
                      ),
                  ],
                ),
                Gap(5.h),
                Text(
                  body,
                  style: textTheme.bodySmall?.copyWith(
                    fontSize: 12.5.sp,
                    height: 1.45,
                    color: AppColors.textSecondary,
                  ),
                ),
                Gap(6.h),
                Text(
                  timeLabel,
                  style: textTheme.labelSmall?.copyWith(
                    fontSize: 11.sp,
                    fontWeight: FontWeight.w500,
                    color: isUnread
                        ? AppColors.primaryLight
                        : AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
