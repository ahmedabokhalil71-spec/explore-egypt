// ignore_for_file: deprecated_member_use

import 'package:explore_egypt/core/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';

class PaymentSimulationNoticeCard extends StatelessWidget {
  const PaymentSimulationNoticeCard({super.key});

  @override
  Widget build(BuildContext context) {
    Theme.of(context);
    return Container(
      padding: EdgeInsetsDirectional.all(12.r),
      decoration: BoxDecoration(
        color: AppColors.primary.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(14.r),
        border: Border.all(
          color: AppColors.primary.withValues(alpha: 0.45),
        ),
      ),
      child: Row(
        children: [
          Icon(
            Icons.info_outline,
            color: AppColors.primary,
            size: 20.sp,
          ),
          Gap(10.w),
          Expanded(
            child: Text(
              'Ù…Ø­Ø§ÙƒØ§Ø© Ø¯ÙØ¹ Ù…Ø­Ù„ÙŠØ© ÙÙ‚Ø· - Ù„Ø§ ÙŠØªÙ… Ø·Ù„Ø¨ Ø£Ùˆ Ø­ÙØ¸ Ø£ÙŠ Ø¨ÙŠØ§Ù†Ø§Øª Ø¨Ø·Ø§Ù‚Ø© Ø­Ù‚ÙŠÙ‚ÙŠØ©',
              style: TextStyle(
                color: AppColors.textPrimary,
                fontSize: 12.sp,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
