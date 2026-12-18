// ignore_for_file: deprecated_member_use

import 'package:explore_egypt/core/theme/app_colors.dart';
import 'package:explore_egypt/features/payment/presentation/cubit/payment_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';

class PaymentMethodsList extends StatelessWidget {
  const PaymentMethodsList({super.key});

  Widget _buildOptionTile({
    required TextTheme textTheme,
    required String title,
    required String subtitle,
    required IconData icon,
    required bool selected,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsetsDirectional.all(14.r),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(16.r),
          border: Border.all(
            color: selected ? AppColors.primary : AppColors.border,
            width: selected ? 1.5 : 1,
          ),
        ),
        child: Row(
          children: [
            Container(
              width: 42.r,
              height: 42.r,
              decoration: BoxDecoration(
                color: AppColors.surfaceElevated,
                borderRadius: BorderRadius.circular(12.r),
              ),
              child: Icon(
                icon,
                color: AppColors.primary,
                size: 22.sp,
              ),
            ),
            Gap(12.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: textTheme.bodyMedium?.copyWith(
                      color: AppColors.textPrimary,
                      fontSize: 14.sp,
                      fontWeight: FontWeight.bold,
                      fontFamily: 'Serif',
                    ),
                  ),
                  Gap(3.h),
                  Text(
                    subtitle,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: AppColors.textSecondary,
                      fontSize: 11.5.sp,
                    ),
                  ),
                ],
              ),
            ),
            Gap(8.w),
            Icon(
              selected ? Icons.check_circle : Icons.radio_button_unchecked,
              color: selected ? AppColors.primary : AppColors.textSecondary,
              size: 22.sp,
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return BlocBuilder<PaymentCubit, PaymentState>(
      builder: (context, state) {
        final cubit = context.read<PaymentCubit>();
        final selectedMethod = state.selectedMethod;

        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _buildOptionTile(
              textTheme: textTheme,
              title: 'محفظة تجريبية',
              subtitle: 'دفع فوري من الرصيد التجريبي',
              icon: Icons.account_balance_wallet_outlined,
              selected: selectedMethod == PaymentMethodType.wallet,
              onTap: () => cubit.selectMethod(PaymentMethodType.wallet),
            ),
            Gap(12.h),
            _buildOptionTile(
              textTheme: textTheme,
              title: 'الدفع نقداً عند الوصول',
              subtitle: 'ادفع عند بوابة المعلم أو المرشد',
              icon: Icons.payments_outlined,
              selected: selectedMethod == PaymentMethodType.cashOnArrival,
              onTap: () => cubit.selectMethod(PaymentMethodType.cashOnArrival),
            ),
            Gap(12.h),
            _buildOptionTile(
              textTheme: textTheme,
              title: 'قسيمة سفر تجريبية',
              subtitle: 'استخدام كود خصم أو قسيمة سياحية',
              icon: Icons.confirmation_number_outlined,
              selected: selectedMethod == PaymentMethodType.voucher,
              onTap: () => cubit.selectMethod(PaymentMethodType.voucher),
            ),
          ],
        );
      },
    );
  }
}
