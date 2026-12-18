// ignore_for_file: deprecated_member_use

import 'package:explore_egypt/core/theme/app_colors.dart';
import 'package:explore_egypt/features/payment/presentation/screens/payment_success_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';

class PaymentReceiptCard extends StatelessWidget {
  const PaymentReceiptCard({super.key});

  Widget _buildDetailRow({
    required String label,
    required String value,
    bool isHighlight = false,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: TextStyle(
            color: AppColors.textSecondary,
            fontSize: 12.5.sp,
          ),
        ),
        Text(
          value,
          style: TextStyle(
            color: isHighlight ? AppColors.primary : AppColors.textPrimary,
            fontSize: 13.sp,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    Theme.of(context);
    final methodLabel = PaymentSuccessScope.of(context).methodLabel;

    return Container(
      padding: EdgeInsetsDirectional.all(16.r),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        children: [
          _buildDetailRow(
            label: 'Ø±Ù‚Ù… Ø§Ù„Ù…Ø±Ø¬Ø¹',
            value: 'TXN-PAY-2026-8492',
            isHighlight: true,
          ),
          Divider(color: AppColors.border, height: 20.h),
          _buildDetailRow(
            label: 'Ø§Ù„Ø®Ø¯Ù…Ø©',
            value: 'Ø´Ø±ÙƒØ© Ø§Ù„Ù†ÙŠÙ„ Ø§Ù„Ù…Ù„ÙƒÙŠØ©',
          ),
          Gap(10.h),
          _buildDetailRow(
            label: 'Ø§Ù„ØªØ§Ø±ÙŠØ®',
            value: '14 Ø¯ÙŠØ³Ù…Ø¨Ø± 2026',
          ),
          Gap(10.h),
          _buildDetailRow(
            label: 'Ø§Ù„ÙˆØ³ÙŠÙ„Ø©',
            value: methodLabel,
          ),
          Divider(color: AppColors.border, height: 20.h),
          _buildDetailRow(
            label: 'Ø§Ù„Ù…Ø¨Ù„Øº Ø§Ù„Ø¥Ø¬Ù…Ø§Ù„ÙŠ',
            value: '4,650 Ø¬.Ù…',
            isHighlight: true,
          ),
        ],
      ),
    );
  }
}
