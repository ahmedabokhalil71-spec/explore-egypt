// ignore_for_file: deprecated_member_use

import 'package:explore_egypt/core/theme/app_colors.dart';
import 'package:explore_egypt/features/payment/presentation/widget/payment_receipt_card.dart';
import 'package:explore_egypt/features/payment/presentation/widget/payment_success_done_button.dart';
import 'package:explore_egypt/features/payment/presentation/widget/payment_success_header.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';

class PaymentSuccessScope extends InheritedWidget {
  const PaymentSuccessScope({
    super.key,
    required this.methodLabel,
    required super.child,
  });

  final String methodLabel;

  static PaymentSuccessScope of(BuildContext context) {
    final scope =
        context.dependOnInheritedWidgetOfExactType<PaymentSuccessScope>();
    assert(scope != null, 'No PaymentSuccessScope found in context.');
    return scope!;
  }

  @override
  bool updateShouldNotify(PaymentSuccessScope oldWidget) {
    return methodLabel != oldWidget.methodLabel;
  }
}

class PaymentSuccessScreen extends StatelessWidget {
  const PaymentSuccessScreen({
    super.key,
    required this.methodLabel,
  });

  final String methodLabel;

  @override
  Widget build(BuildContext context) {
    Theme.of(context);
    return PaymentSuccessScope(
      methodLabel: methodLabel,
      child: Scaffold(
        backgroundColor: AppColors.background,
        body: SafeArea(
          child: Padding(
            padding: EdgeInsetsDirectional.symmetric(
              horizontal: 20.w,
              vertical: 14.h,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Spacer(),
                const PaymentSuccessHeader(),
                Gap(24.h),
                const PaymentReceiptCard(),
                const Spacer(),
                const PaymentSuccessDoneButton(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
