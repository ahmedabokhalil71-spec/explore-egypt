// ignore_for_file: deprecated_member_use

import 'package:explore_egypt/core/theme/app_colors.dart';
import 'package:explore_egypt/features/payment/presentation/cubit/payment_cubit.dart';
import 'package:explore_egypt/features/payment/presentation/widget/transactions_history_header.dart';
import 'package:explore_egypt/features/payment/presentation/widget/transactions_history_list.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class TransactionsHistoryScreen extends StatelessWidget {
  const TransactionsHistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    Theme.of(context);
    return BlocProvider(
      create: (_) => PaymentCubit(),
      child: Scaffold(
        backgroundColor: AppColors.background,
        appBar: const TransactionsHistoryHeader(),
        body: const SafeArea(
          child: TransactionsHistoryList(),
        ),
      ),
    );
  }
}
