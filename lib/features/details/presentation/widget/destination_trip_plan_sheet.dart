import 'package:explore_egypt/core/theme/app_colors.dart';
import 'package:explore_egypt/features/payment/presentation/screens/payment_methods_screen.dart';
import 'package:explore_egypt/features/video/presentation/screens/video_library_screen.dart';
import 'package:explore_egypt/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';

class DestinationTripPlanSheet extends StatelessWidget {
  const DestinationTripPlanSheet({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final textTheme = Theme.of(context).textTheme;

    return Padding(
      padding: EdgeInsetsDirectional.all(20.w),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            'خطة الرحلة • ${l10n.destKarnakTitle}',
            style: textTheme.titleMedium?.copyWith(
              color: AppColors.textPrimary,
              fontSize: 17.sp,
              fontWeight: FontWeight.bold,
              fontFamily: 'Serif',
            ),
          ),
          Gap(6.h),
          Text(
            '${l10n.destKarnakLocation} • جولة سياحية متكاملة مع مرشد معتمد وتذاكر الدخول',
            style: textTheme.bodySmall?.copyWith(
              color: AppColors.textSecondary,
              fontSize: 12.5.sp,
            ),
          ),
          Gap(16.h),
          OutlinedButton.icon(
            onPressed: () {
              final navigator = Navigator.of(context);
              navigator.pop();
              navigator.push(
                MaterialPageRoute<void>(
                  builder: (_) => const VideoLibraryScreen(),
                ),
              );
            },
            icon: const Icon(
              Icons.play_circle_outline,
              color: AppColors.primary,
            ),
            label: Text(
              'مشاهدة فيديو المعلم',
              style: TextStyle(
                color: AppColors.primary,
                fontSize: 13.5.sp,
                fontWeight: FontWeight.w600,
              ),
            ),
            style: OutlinedButton.styleFrom(
              side: const BorderSide(color: AppColors.primary),
              padding: EdgeInsetsDirectional.symmetric(vertical: 12.h),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14.r),
              ),
            ),
          ),
          Gap(10.h),
          ElevatedButton(
            onPressed: () {
              final navigator = Navigator.of(context);
              navigator.pop();
              navigator.push(
                MaterialPageRoute<void>(
                  builder: (_) => const PaymentMethodsScreen(),
                ),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primary,
              foregroundColor: AppColors.black,
              elevation: 0,
              padding: EdgeInsetsDirectional.symmetric(vertical: 14.h),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14.r),
              ),
            ),
            child: Text(
              'احجز وادفع الآن',
              style: TextStyle(
                color: AppColors.black,
                fontSize: 14.5.sp,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
