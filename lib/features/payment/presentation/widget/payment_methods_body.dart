// ignore_for_file: deprecated_member_use

import 'package:explore_egypt/features/payment/presentation/widget/payment_methods_continue_button.dart';
import 'package:explore_egypt/features/payment/presentation/widget/payment_methods_list.dart';
import 'package:explore_egypt/features/payment/presentation/widget/payment_simulation_notice_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';

class PaymentMethodsBody extends StatelessWidget {
  const PaymentMethodsBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsetsDirectional.symmetric(
        horizontal: 20.w,
        vertical: 14.h,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const PaymentSimulationNoticeCard(),
                  Gap(18.h),
                  const PaymentMethodsList(),
                ],
              ),
            ),
          ),
          Gap(16.h),
          const PaymentMethodsContinueButton(),
        ],
      ),
    );
  }
}
