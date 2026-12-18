// ignore_for_file: deprecated_member_use

import 'package:explore_egypt/core/theme/app_colors.dart';
import 'package:explore_egypt/features/payment/presentation/cubit/payment_cubit.dart';
import 'package:explore_egypt/features/payment/presentation/widget/payment_methods_body.dart';
import 'package:explore_egypt/features/payment/presentation/widget/payment_methods_header.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class PaymentMethodsScreen extends StatelessWidget {
  const PaymentMethodsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    Theme.of(context);
    return BlocProvider(
      create: (_) => PaymentCubit(),
      child: Scaffold(
        backgroundColor: AppColors.background,
        appBar: const PaymentMethodsHeader(),
        body: const SafeArea(
          child: PaymentMethodsBody(),
        ),
      ),
    );
  }
}
