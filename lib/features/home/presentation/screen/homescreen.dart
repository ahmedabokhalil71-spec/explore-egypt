// ignore_for_file: deprecated_member_use

import 'package:explore_egypt/core/theme/app_colors.dart';
import 'package:explore_egypt/features/home/presentation/cubit/home_nav_cubit.dart';
import 'package:explore_egypt/features/home/presentation/widget/home_bottom_nav_bar.dart';
import 'package:explore_egypt/features/home/presentation/widget/home_tabs_body.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    Theme.of(context);
    return BlocProvider(
      create: (_) => HomeNavCubit(),
      child: Scaffold(
        backgroundColor: AppColors.background,
        body: const HomeTabsBody(),
        bottomNavigationBar: const HomeBottomNavBar(),
      ),
    );
  }
}
