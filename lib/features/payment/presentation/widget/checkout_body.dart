// ignore_for_file: deprecated_member_use

import 'package:explore_egypt/features/payment/presentation/widget/checkout_confirm_button.dart';
import 'package:explore_egypt/features/payment/presentation/widget/checkout_price_summary_card.dart';
import 'package:explore_egypt/features/payment/presentation/widget/checkout_selected_method_card.dart';
import 'package:explore_egypt/features/payment/presentation/widget/checkout_trip_summary_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';

class CheckoutBody extends StatelessWidget {
  const CheckoutBody({super.key});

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
                  const CheckoutTripSummaryCard(),
                  Gap(16.h),
                  const CheckoutPriceSummaryCard(),
                  Gap(16.h),
                  const CheckoutSelectedMethodCard(),
                ],
              ),
            ),
          ),
          Gap(16.h),
          const CheckoutConfirmButton(),
        ],
      ),
    );
  }
}
