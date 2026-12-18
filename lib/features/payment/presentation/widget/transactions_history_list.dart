// ignore_for_file: deprecated_member_use

import 'package:explore_egypt/core/theme/app_colors.dart';
import 'package:explore_egypt/features/payment/presentation/cubit/payment_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';

class TransactionsHistoryList extends StatelessWidget {
  const TransactionsHistoryList({super.key});

  Widget _buildStatusBadge({
    required String status,
    required bool isCompleted,
  }) {
    return Container(
      padding: EdgeInsetsDirectional.symmetric(
        horizontal: 10.w,
        vertical: 4.h,
      ),
      decoration: BoxDecoration(
        color: isCompleted
            ? AppColors.primary.withValues(alpha: 0.15)
            : AppColors.surfaceElevated,
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: Text(
        status,
        style: TextStyle(
          color: isCompleted ? AppColors.primary : AppColors.textSecondary,
          fontSize: 11.sp,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget _buildTransactionCard({
    required BuildContext context,
    required TextTheme textTheme,
    required TransactionRecord transaction,
  }) {
    final isCompleted = transaction.status == 'مكتملة';

    return Container(
      padding: EdgeInsetsDirectional.all(14.r),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  transaction.title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: textTheme.bodyMedium?.copyWith(
                    color: AppColors.textPrimary,
                    fontSize: 14.sp,
                    fontWeight: FontWeight.bold,
                    fontFamily: 'Serif',
                  ),
                ),
              ),
              Gap(8.w),
              _buildStatusBadge(
                status: transaction.status,
                isCompleted: isCompleted,
              ),
            ],
          ),
          Gap(6.h),
          Text(
            '${transaction.date} • ${transaction.methodLabel}',
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              color: AppColors.textSecondary,
              fontSize: 11.5.sp,
            ),
          ),
          Gap(10.h),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                transaction.amount,
                style: TextStyle(
                  color: AppColors.primary,
                  fontSize: 15.sp,
                  fontWeight: FontWeight.w800,
                ),
              ),
              TextButton(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('مرجع العملية: ${transaction.id}'),
                    ),
                  );
                },
                child: Text(
                  'عرض التفاصيل',
                  style: TextStyle(
                    color: AppColors.primary,
                    fontSize: 12.5.sp,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return BlocBuilder<PaymentCubit, PaymentState>(
      builder: (context, state) {
        return ListView.separated(
          padding: EdgeInsetsDirectional.symmetric(
            horizontal: 20.w,
            vertical: 14.h,
          ),
          itemCount: state.transactions.length,
          separatorBuilder: (_, _) => Gap(12.h),
          itemBuilder: (context, index) {
            final item = state.transactions[index];
            return _buildTransactionCard(
              context: context,
              textTheme: textTheme,
              transaction: item,
            );
          },
        );
      },
    );
  }
}
