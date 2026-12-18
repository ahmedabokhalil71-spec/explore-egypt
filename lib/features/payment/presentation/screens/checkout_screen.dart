// ignore_for_file: deprecated_member_use

import 'package:explore_egypt/core/theme/app_colors.dart';
import 'package:explore_egypt/features/payment/presentation/widget/checkout_body.dart';
import 'package:explore_egypt/features/payment/presentation/widget/checkout_header.dart';
import 'package:flutter/material.dart';

class CheckoutScreen extends StatelessWidget {
  const CheckoutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    Theme.of(context);
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: const CheckoutHeader(),
      body: const SafeArea(
        child: CheckoutBody(),
      ),
    );
  }
}
